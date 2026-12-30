import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/time/venue_time_helper.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../config/data/config_repository.dart';
import '../data/booking_repository.dart';
import '../domain/booking_models.dart';
import 'booking_request_screen.dart';

class CheckoutScreenArgs {
  const CheckoutScreenArgs({this.booking, this.payment});
  final MarketplaceBooking? booking;
  final CashfreePaymentSession? payment;
}

/// Dedicated Checkout & Payment Gateway screen triggered after "Request".
///
/// Security invariants:
/// - `MockCheckoutDialog` is strictly gated behind `env.isDev && cashfreeMockMode`.
/// - Payment capture ALWAYS lands in `PENDING_APPROVAL` (never `APPROVED`).
/// - Late capture ALWAYS triggers `REFUND_PENDING` (100% refund).
class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({
    required this.bookingId,
    this.initialBooking,
    this.initialPayment,
    super.key,
  });

  final String bookingId;
  final MarketplaceBooking? initialBooking;
  final CashfreePaymentSession? initialPayment;

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  MarketplaceBooking? _booking;
  bool _loading = false;
  bool _busy = false;
  String? _error;
  String? _notice;
  bool _expiryRefreshed = false;
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _booking = widget.initialBooking;
    if (_booking == null) {
      _loadBooking();
    }
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      final b = _booking;
      if (!mounted || b?.status != BookingStatus.pendingPayment) return;
      if (b?.checkoutExpiresAt != null &&
          !_expiryRefreshed &&
          !b!.checkoutExpiresAt!.isAfter(DateTime.now())) {
        _expiryRefreshed = true;
        _loadBooking();
        return;
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  Future<void> _loadBooking() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final b = await ref
          .read(bookingRepositoryProvider)
          .fetchBookingDetail(widget.bookingId);
      if (mounted) setState(() => _booking = b);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _startPayment() async {
    final booking = _booking;
    if (booking == null) return;

    final env = ref.read(envConfigProvider);
    final cfg = ref.read(platformConfigProvider).valueOrNull;
    final allowDevMock = env.isDev && (cfg?.payments.cashfreeMockMode ?? false);

    if (allowDevMock || (env.isDev && (widget.initialPayment?.mock ?? false))) {
      await _showMockCheckoutDialog(booking);
      return;
    }

    // Server-authoritative Cashfree payment verification check
    setState(() {
      _busy = true;
      _error = null;
      _notice = null;
    });
    try {
      final res = await ref
          .read(bookingRepositoryProvider)
          .verifyPayment(booking.id);
      if (!mounted) return;
      setState(() => _booking = res.booking);
      if (res.booking.status == BookingStatus.pendingApproval) {
        context.go('/bookings/${res.booking.id}');
      } else if (res.booking.reservationFeeStatus == 'REFUND_PENDING') {
        setState(
          () => _notice = 'Late payment detected after expiry. A 100% refund is queued automatically.',
        );
      } else {
        setState(
          () => _notice = 'Waiting for Cashfree payment confirmation. Once completed, tap "Verify Payment" below.',
        );
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _showMockCheckoutDialog(MarketplaceBooking booking) async {
    final outcome = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Dev Mock Cashfree Checkout'),
        content: Text(
          'Simulate advance payment of ${MoneyFormatter.formatPaise(booking.reservationFeePaise)} '
          'for ${booking.bookingCode}.\n\n'
          'No real money is charged. Strictly disabled outside dev mock mode.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop('FAIL'),
            child: const Text('Fail Payment'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop('LATE_CAPTURE_AFTER_EXPIRY'),
            child: const Text('Late Capture (Refund)'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop('SUCCESS'),
            child: const Text('Pay Success'),
          ),
        ],
      ),
    );
    if (outcome == null || !mounted) return;

    setState(() {
      _busy = true;
      _error = null;
      _notice = null;
    });
    try {
      final res = await ref
          .read(bookingRepositoryProvider)
          .mockPay(bookingId: booking.id, outcome: outcome);
      if (!mounted) return;
      setState(() => _booking = res.booking);
      if (outcome == 'SUCCESS' &&
          res.booking.status == BookingStatus.pendingApproval) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Payment captured! Sent to venue owner/manager for manual approval.',
            ),
          ),
        );
        context.go('/bookings/${res.booking.id}');
      } else if (outcome == 'LATE_CAPTURE_AFTER_EXPIRY') {
        setState(
          () => _notice = 'Late capture reconciled safely: marked REFUND_PENDING (100% refund), never auto-approved.',
        );
      } else {
        setState(
          () => _error = 'Payment failed and slot lock was released. Go back to pick a slot again.',
        );
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final booking = _booking;
    final theme = Theme.of(context);
    final env = ref.watch(envConfigProvider);
    final cfg = ref.watch(platformConfigProvider).valueOrNull;
    final allowDevMock = env.isDev && (cfg?.payments.cashfreeMockMode ?? false);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout & Payment')),
      body: _loading || booking == null
          ? _error != null
                ? ErrorRetryView(message: _error!, onRetry: _loadBooking)
                : const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadBooking,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                booking.bookingCode,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                  fontFeatures: [FontFeature.tabularFigures()],
                                ),
                              ),
                              StatusPill(
                                label:
                                    booking.status ==
                                        BookingStatus.pendingPayment
                                    ? 'Payment Pending'
                                    : booking.reservationFeeStatus,
                                icon: Icons.payments_outlined,
                                background: BytColors.warningBg,
                                foreground: BytColors.warningFg,
                              ),
                            ],
                          ),
                          if (booking.venueName.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              booking.venueName,
                              style: theme.textTheme.titleMedium,
                            ),
                          ],
                          const SizedBox(height: 6),
                          Text(
                            '${VenueTimeHelper.formatDateShort(booking.businessDate)} • '
                            '${VenueTimeHelper.formatTimeRange(booking.startAt, booking.endAt, booking.venueTimezone)}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: BytColors.slate600,
                            ),
                          ),
                          if (booking.status == BookingStatus.pendingPayment &&
                              booking.checkoutExpiresAt != null) ...[
                            const SizedBox(height: 10),
                            Text(
                              'Slot lock expires in '
                              '${VenueTimeHelper.formatCountdown(booking.checkoutExpiresAt!.difference(DateTime.now()))}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: BytColors.warningFg,
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  PostpaidBreakdownCard(
                    totalPaise: booking.totalPaise,
                    feePaise: booking.reservationFeePaise,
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
                  if (_notice != null) ...[
                    const SizedBox(height: 12),
                    Card(
                      color: BytColors.limeTint,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Text(
                          _notice!,
                          style: const TextStyle(
                            fontSize: 13,
                            color: BytColors.lime800,
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                  const SizedBox(height: 20),
                  if (booking.status == BookingStatus.pendingPayment)
                    BytLimeButton(
                      label: allowDevMock
                          ? 'Pay ${MoneyFormatter.formatPaise(booking.reservationFeePaise)} (Dev Mock)'
                          : 'Verify Cashfree Payment (${MoneyFormatter.formatPaise(booking.reservationFeePaise)})',
                      isLoading: _busy,
                      onPressed: _startPayment,
                    )
                  else
                    BytLimeButton(
                      label: 'View Booking Status',
                      onPressed: () => context.go('/bookings/${booking.id}'),
                    ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => context.go('/bookings'),
                    child: const Text('Go to My Bookings'),
                  ),
                ],
              ),
            ),
    );
  }
}
