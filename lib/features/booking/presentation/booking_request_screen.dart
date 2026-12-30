import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/time/venue_time_helper.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../auth/data/auth_repository.dart';
import '../../auth/domain/auth_models.dart';
import '../data/booking_repository.dart';
import '../domain/booking_models.dart';
import 'checkout_screen.dart';

class BookingRequestScreen extends ConsumerStatefulWidget {
  const BookingRequestScreen({
    required this.venueId,
    required this.packageId,
    required this.businessDate,
    required this.startAtIso,
    required this.endAtIso,
    super.key,
  });

  final String venueId;
  final String packageId;
  final String businessDate;
  final String startAtIso;
  final String endAtIso;

  @override
  ConsumerState<BookingRequestScreen> createState() =>
      _BookingRequestScreenState();
}

class _BookingRequestScreenState extends ConsumerState<BookingRequestScreen> {
  final _notesCtrl = TextEditingController();
  late final String _idempotencyKey = const Uuid().v4();

  MarketplaceQuote? _quote;
  bool _payFee = false;
  bool _loading = true;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchQuote();
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _fetchQuote() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final q = await ref
          .read(bookingRepositoryProvider)
          .fetchQuote(
            venueId: widget.venueId,
            packageId: widget.packageId,
            businessDate: widget.businessDate,
            startAtIso: widget.startAtIso,
            endAtIso: widget.endAtIso,
          );
      if (!mounted) return;
      setState(() {
        _quote = q;
        _payFee = q.reservationFeeMode == 'MANDATORY';
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _submit() async {
    final auth = ref.read(authControllerProvider);
    final currentRoute = Uri.encodeComponent(
      '/venues/${widget.venueId}/request'
      '?packageId=${widget.packageId}'
      '&date=${widget.businessDate}'
      '&startAt=${Uri.encodeComponent(widget.startAtIso)}'
      '&endAt=${Uri.encodeComponent(widget.endAtIso)}',
    );
    if (auth is! AuthAuthenticated) {
      context.push('/login?next=$currentRoute');
      return;
    }
    if (auth.user.needsPhone || auth.user.phoneE164 == null) {
      context.push('/login/phone?next=$currentRoute');
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final res = await ref
          .read(bookingRepositoryProvider)
          .submitBookingRequest(
            venueId: widget.venueId,
            packageId: widget.packageId,
            businessDate: widget.businessDate,
            startAtIso: widget.startAtIso,
            endAtIso: widget.endAtIso,
            payReservationFee: _payFee,
            idempotencyKey: _idempotencyKey,
            notes: _notesCtrl.text,
          );
      if (!mounted) return;

      if (res.payment != null ||
          res.booking.status == BookingStatus.pendingPayment) {
        context.go(
          '/bookings/${res.booking.id}/checkout',
          extra: CheckoutScreenArgs(booking: res.booking, payment: res.payment),
        );
        return;
      }

      context.go('/bookings/${res.booking.id}');
    } on ConflictException catch (e) {
      if (mounted) {
        setState(
          () =>
              _error = '${e.message} Go back and pick another available slot.',
        );
      }
    } on ApiException catch (e) {
      if (e.code == 'PHONE_REQUIRED' && mounted) {
        context.push('/login/phone?next=$currentRoute');
        return;
      }
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Review Booking Request')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _quote == null
          ? ErrorRetryView(
              message: _error ?? 'Could not compute quote.',
              onRetry: _fetchQuote,
            )
          : RefreshIndicator(
              onRefresh: _fetchQuote,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            VenueTimeHelper.formatDateShort(
                              widget.businessDate,
                            ),
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${VenueTimeHelper.formatTimeRange(DateTime.parse(widget.startAtIso), DateTime.parse(widget.endAtIso), 'Asia/Kolkata')} · '
                            '${(_quote!.durationMinutes / 60).toStringAsFixed(_quote!.durationMinutes % 60 == 0 ? 0 : 1)} hr',
                            style: const TextStyle(
                              fontSize: 13,
                              color: BytColors.slate600,
                            ),
                          ),
                          if (_quote!.breakdown.isNotEmpty) ...[
                            const Divider(height: 16),
                            for (final line in _quote!.breakdown)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 2,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${line.label} (${MoneyFormatter.formatPaise(line.ratePerHourPaise)}/hr base)',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: BytColors.slate600,
                                      ),
                                    ),
                                    Text(
                                      MoneyFormatter.formatPaise(
                                        line.amountPaise,
                                      ),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        fontFeatures: [
                                          FontFeature.tabularFigures(),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                          if (_quote!.discountPaise > 0) ...[
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Bundle discount',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: BytColors.lime800,
                                  ),
                                ),
                                Text(
                                  '− ${MoneyFormatter.formatPaise(_quote!.discountPaise)}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: BytColors.lime800,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  PostpaidBreakdownCard(
                    totalPaise: _quote!.totalPaise,
                    feePaise: _payFee
                        ? _quote!.suggestedReservationFeePaise
                        : 0,
                  ),
                  const SizedBox(height: 12),
                  if (_quote!.reservationFeeMode == 'OPTIONAL' &&
                      _quote!.suggestedReservationFeePaise > 0)
                    Card(
                      child: SwitchListTile(
                        value: _payFee,
                        onChanged: (v) => setState(() => _payFee = v),
                        title: Text(
                          'Pay ${MoneyFormatter.formatPaise(_quote!.suggestedReservationFeePaise)} reservation fee now',
                        ),
                        subtitle: const Text(AppStrings.postpaidNote),
                      ),
                    ),
                  if (_quote!.reservationFeeMode == 'MANDATORY')
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'This venue requires the reservation fee above when submitting a request.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  const SizedBox(height: 12),
                  const Card(
                    color: BytColors.pendingBg,
                    child: Padding(
                      padding: EdgeInsets.all(14),
                      child: Text(
                        AppStrings.approvalRequiredNotice,
                        style: TextStyle(
                          fontSize: 12,
                          color: BytColors.pendingFg,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _notesCtrl,
                    maxLength: 240,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Notes for venue (optional)',
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _error!,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                  const SizedBox(height: 18),
                  BytLimeButton(
                    label: _payFee
                        ? 'Continue to Checkout'
                        : 'Submit Booking Request',
                    isLoading: _submitting,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
    );
  }
}

/// Reusable transparent postpaid bill breakdown widget (deducts fee from total).
class PostpaidBreakdownCard extends StatelessWidget {
  const PostpaidBreakdownCard({
    required this.totalPaise,
    required this.feePaise,
    super.key,
  });

  final int totalPaise;
  final int feePaise;

  @override
  Widget build(BuildContext context) {
    final remaining = (totalPaise - feePaise).clamp(0, totalPaise);
    Widget row(String label, String value, {bool bold = false}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
              fontSize: bold ? 15 : 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
              fontSize: bold ? 16 : 14,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bill Breakdown',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            row('Booking total', MoneyFormatter.formatPaise(totalPaise)),
            row(
              'Reservation fee paid (deducted)',
              '− ${MoneyFormatter.formatPaise(feePaise)}',
            ),
            const Divider(height: 18),
            row(
              'Remaining payable at venue',
              MoneyFormatter.formatPaise(remaining),
              bold: true,
            ),
          ],
        ),
      ),
    );
  }
}
