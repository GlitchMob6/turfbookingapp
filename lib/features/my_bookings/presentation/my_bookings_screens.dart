import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/time/venue_time_helper.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../booking/data/booking_repository.dart';
import '../../booking/domain/booking_models.dart';
import '../../booking/presentation/booking_request_screen.dart';

(String, IconData, Color, Color) statusMeta(BookingStatus status) =>
    switch (status) {
      BookingStatus.pendingPayment => (
        'Payment pending',
        Icons.payment_rounded,
        BytColors.warningBg,
        BytColors.warningFg,
      ),
      BookingStatus.pendingApproval => (
        'Awaiting approval',
        Icons.hourglass_top_rounded,
        BytColors.pendingBg,
        BytColors.pendingFg,
      ),
      BookingStatus.approved => (
        'Approved',
        Icons.check_circle_outline_rounded,
        BytColors.successBg,
        BytColors.successFg,
      ),
      BookingStatus.attendanceConfirmed => (
        'Attending',
        Icons.verified_rounded,
        BytColors.limeTint,
        BytColors.lime800,
      ),
      BookingStatus.checkedIn => (
        'Checked in',
        Icons.qr_code_scanner_rounded,
        BytColors.successBg,
        BytColors.successFg,
      ),
      BookingStatus.completed => (
        'Completed',
        Icons.done_all_rounded,
        BytColors.successBg,
        BytColors.successFg,
      ),
      BookingStatus.rejected => (
        'Rejected (100% refund)',
        Icons.cancel_outlined,
        BytColors.dangerBg,
        BytColors.dangerFg,
      ),
      BookingStatus.approvalExpired => (
        'Approval expired',
        Icons.timer_off_rounded,
        BytColors.slate200,
        BytColors.slate600,
      ),
      BookingStatus.cancelledByCustomer => (
        'Cancelled',
        Icons.close_rounded,
        BytColors.slate200,
        BytColors.slate600,
      ),
      BookingStatus.autoCancelledNoConfirm => (
        'Auto-cancelled',
        Icons.event_busy_rounded,
        BytColors.dangerBg,
        BytColors.dangerFg,
      ),
      BookingStatus.cancelledByVenue => (
        'Venue cancelled',
        Icons.block_rounded,
        BytColors.dangerBg,
        BytColors.dangerFg,
      ),
      BookingStatus.noShow => (
        'No-show',
        Icons.person_off_rounded,
        BytColors.dangerBg,
        BytColors.dangerFg,
      ),
      BookingStatus.paymentFailed => (
        'Payment failed',
        Icons.error_outline_rounded,
        BytColors.dangerBg,
        BytColors.dangerFg,
      ),
    };

class MyBookingsScreen extends ConsumerStatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  ConsumerState<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends ConsumerState<MyBookingsScreen> {
  Future<
    ({List<MarketplaceBooking> items, bool fromCache, DateTime? syncedAt})
  >?
  _future;

  @override
  void initState() {
    super.initState();
    _future = ref.read(bookingRepositoryProvider).fetchMyBookings();
  }

  Future<void> _reload() async {
    final next = ref.read(bookingRepositoryProvider).fetchMyBookings();
    setState(() {
      _future = next;
    });
    await next;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: FutureBuilder(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return RefreshIndicator(
              onRefresh: _reload,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 80),
                  ErrorRetryView(
                    message: snap.error.toString(),
                    onRetry: _reload,
                  ),
                ],
              ),
            );
          }
          final payload = snap.data!;
          if (payload.items.isEmpty) {
            return RefreshIndicator(
              onRefresh: _reload,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 80),
                  EmptyStateView(
                    icon: Icons.sports_cricket_outlined,
                    title: 'No bookings yet',
                    subtitle:
                        'Discover nearby venues and request your first match.',
                    action: BytLimeButton(
                      label: 'Browse Venues',
                      onPressed: () => context.go('/'),
                    ),
                  ),
                ],
              ),
            );
          }
          return Column(
            children: [
              if (payload.fromCache)
                const OfflineBanner(
                  message: 'Offline copy — showing saved upcoming QR passes.',
                ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _reload,
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    itemCount: payload.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, i) {
                      final b = payload.items[i];
                      final (label, icon, bg, fg) = statusMeta(b.status);
                      return Card(
                        child: ListTile(
                          onTap: () => context.push(
                            b.status == BookingStatus.pendingPayment
                                ? '/bookings/${b.id}/checkout'
                                : '/bookings/${b.id}',
                          ),
                          title: Text(
                            b.venueName.isNotEmpty
                                ? '${b.venueName} · ${b.bookingCode}'
                                : b.bookingCode,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            '${VenueTimeHelper.formatDateShort(b.businessDate)} • '
                            '${VenueTimeHelper.formatTimeRange(b.startAt, b.endAt, b.venueTimezone)}'
                            '${b.status == BookingStatus.pendingPayment ? '\nTap to complete payment' : ''}',
                          ),
                          trailing: StatusPill(
                            label: label,
                            icon: icon,
                            background: bg,
                            foreground: fg,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class BookingDetailScreen extends ConsumerStatefulWidget {
  const BookingDetailScreen({required this.bookingId, super.key});
  final String bookingId;

  @override
  ConsumerState<BookingDetailScreen> createState() =>
      _BookingDetailScreenState();
}

class _BookingDetailScreenState extends ConsumerState<BookingDetailScreen> {
  MarketplaceBooking? _booking;
  bool _loading = true;
  bool _busy = false;
  String? _error;
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _load();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _booking?.status == BookingStatus.pendingApproval) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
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

  Future<void> _confirmAttendance() async {
    setState(() => _busy = true);
    try {
      final updated = await ref
          .read(bookingRepositoryProvider)
          .confirmAttendance(widget.bookingId);
      if (mounted) setState(() => _booking = updated);
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _cancel() async {
    setState(() => _busy = true);
    try {
      final res = await ref
          .read(bookingRepositoryProvider)
          .cancelBooking(widget.bookingId);
      if (!mounted) return;
      setState(() => _booking = res.booking);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            res.refundPaise > 0
                ? 'Cancelled (${res.refundPercent}% refund: ${MoneyFormatter.formatPaise(res.refundPaise)}).'
                : 'Booking cancelled.',
          ),
        ),
      );
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_booking == null) {
      return Scaffold(
        appBar: AppBar(),
        body: ErrorRetryView(
          message: _error ?? 'Booking not found.',
          onRetry: _load,
        ),
      );
    }

    final b = _booking!;
    final (label, icon, bg, fg) = statusMeta(b.status);
    final remainingApproval = b.approvalDeadlineAt?.difference(DateTime.now());
    final canCancel =
        b.status == BookingStatus.pendingPayment ||
        b.status == BookingStatus.pendingApproval ||
        b.status == BookingStatus.approved ||
        b.status == BookingStatus.attendanceConfirmed;

    return Scaffold(
      appBar: AppBar(title: Text(b.bookingCode)),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: StatusPill(
                label: label,
                icon: icon,
                background: bg,
                foreground: fg,
              ),
            ),
            const SizedBox(height: 12),
            if (b.venueName.isNotEmpty) ...[
              Text(b.venueName, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
            ],
            Text(
              '${VenueTimeHelper.formatDateShort(b.businessDate)} • '
              '${VenueTimeHelper.formatTimeRange(b.startAt, b.endAt, b.venueTimezone)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (b.status == BookingStatus.pendingPayment) ...[
              const SizedBox(height: 12),
              BytLimeButton(
                label:
                    'Complete Payment (${MoneyFormatter.formatPaise(b.reservationFeePaise)})',
                onPressed: () => context.push('/bookings/${b.id}/checkout'),
              ),
            ],
            if (b.status == BookingStatus.pendingApproval &&
                remainingApproval != null) ...[
              const SizedBox(height: 12),
              Card(
                color: BytColors.pendingBg,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    'Awaiting manual venue approval — '
                    '${VenueTimeHelper.formatCountdown(remainingApproval)} remaining. '
                    'If unanswered, your slot is released and any fee is refunded 100%.',
                    style: const TextStyle(color: BytColors.pendingFg),
                  ),
                ),
              ),
            ],
            if (b.qrPayload != null) ...[
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Crisp white quiet-zone even in Dark Mode for reliable QR scanning
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: QrImageView(
                          data: b.qrPayload!,
                          size: 180,
                          backgroundColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        b.bookingCode,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: () => Share.share(
                          'BookYourPlay Booking Pass\n'
                          'Code: ${b.bookingCode}\n'
                          'When: ${VenueTimeHelper.formatDateShort(b.businessDate)} '
                          '${VenueTimeHelper.formatTimeRange(b.startAt, b.endAt, b.venueTimezone)}',
                        ),
                        icon: const Icon(Icons.share_rounded, size: 18),
                        label: const Text('Share Pass'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 14),
            PostpaidBreakdownCard(
              totalPaise: b.totalPaise,
              feePaise: b.reservationFeeStatus == 'PAID'
                  ? b.reservationFeePaise
                  : 0,
            ),
            const SizedBox(height: 14),
            if (b.status == BookingStatus.approved) ...[
              BytLimeButton(
                label: 'Confirm Attendance',
                icon: Icons.verified_rounded,
                isLoading: _busy,
                onPressed: _confirmAttendance,
              ),
              const SizedBox(height: 6),
              const Text(
                AppStrings.attendanceConfirmationNote,
                style: TextStyle(fontSize: 12, color: BytColors.slate600),
              ),
              const SizedBox(height: 12),
            ],
            if (b.status == BookingStatus.completed) ...[
              BytLimeButton(
                label: 'View Digital Receipt',
                icon: Icons.receipt_long_rounded,
                onPressed: () => context.push('/bookings/${b.id}/receipt'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => context.push('/bookings/${b.id}/review'),
                icon: const Icon(Icons.star_outline_rounded),
                label: const Text('Write Verified Review'),
              ),
            ],
            if (canCancel) ...[
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: _busy ? null : _cancel,
                style: OutlinedButton.styleFrom(
                  foregroundColor: BytColors.dangerFg,
                ),
                child: Text(
                  b.status == BookingStatus.pendingApproval
                      ? 'Cancel Request (100% Refund)'
                      : 'Cancel Booking',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
