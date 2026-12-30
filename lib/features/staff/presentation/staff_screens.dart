import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/api_exception.dart';
import '../../../core/storage/app_prefs.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/time/venue_time_helper.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../auth/data/auth_repository.dart';
import '../../auth/domain/auth_models.dart';
import '../../booking/domain/booking_models.dart';
import '../../booking/presentation/booking_request_screen.dart';
import '../../my_bookings/presentation/my_bookings_screens.dart';
import '../data/staff_repository.dart';

class StaffOpsHomeScreen extends ConsumerStatefulWidget {
  const StaffOpsHomeScreen({super.key});

  @override
  ConsumerState<StaffOpsHomeScreen> createState() => _StaffOpsHomeScreenState();
}

class _StaffOpsHomeScreenState extends ConsumerState<StaffOpsHomeScreen>
    with WidgetsBindingObserver {
  String _selectedDate = _todayIso();
  List<MarketplaceBooking> _bookings = const [];
  bool _loading = false;
  bool _initialLoaded = false;
  final Set<String> _knownPendingIds = <String>{};
  String? _error;
  Timer? _pollTimer;

  static String _todayIso() {
    final now = DateTime.now().toUtc().add(
      const Duration(hours: 5, minutes: 30),
    );
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _pollTimer = Timer.periodic(
      const Duration(seconds: 15),
      (_) => _load(silent: true),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pollTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _load(silent: true);
  }

  StaffAssignedVenue? _activeVenue(AuthUser user) {
    if (user.assignedVenues.isEmpty) return null;
    final pickedId = ref.read(selectedStaffVenueIdProvider);
    return user.assignedVenues
            .where((v) => v.venueId == pickedId)
            .firstOrNull ??
        user.assignedVenues.first;
  }

  Future<void> _load({bool silent = false}) async {
    final auth = ref.read(authControllerProvider);
    if (auth is! AuthAuthenticated) return;
    final venue = _activeVenue(auth.user);
    if (venue == null) return;

    if (!silent && mounted) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final list = await ref
          .read(staffRepositoryProvider)
          .fetchVenueBookings(venueId: venue.venueId, date: _selectedDate);
      if (!mounted) return;
      final pendingNow = list
          .where((b) => b.status == BookingStatus.pendingApproval)
          .toList();
      final fresh = _initialLoaded
          ? pendingNow.where((b) => !_knownPendingIds.contains(b.id)).toList()
          : const <MarketplaceBooking>[];
      _knownPendingIds
        ..clear()
        ..addAll(pendingNow.map((b) => b.id));
      _initialLoaded = true;
      setState(() => _bookings = list);
      if (fresh.isNotEmpty) {
        final latest = fresh.first;
        HapticFeedback.mediumImpact();
        SystemSound.play(SystemSoundType.alert);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: BytColors.navy900,
            content: Text(
              'New request: ${latest.bookingCode} (${MoneyFormatter.formatPaise(latest.totalPaise)})',
              style: const TextStyle(color: Colors.white),
            ),
            action: SnackBarAction(
              label: 'Review',
              textColor: BytColors.lime400,
              onPressed: () => context
                  .push('/staff/bookings/${latest.id}', extra: latest)
                  .then((_) => _load(silent: true)),
            ),
          ),
        );
      }
    } on ApiException catch (e) {
      if (!silent && mounted) setState(() => _error = e.message);
    } finally {
      if (!silent && mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authControllerProvider);
    final user = auth is AuthAuthenticated ? auth.user : null;
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final venue = _activeVenue(user);
    final perms = venue?.permissions ?? const <String>[];
    final canScan = perms.contains('checkin.qr');
    final pendingCount = _bookings
        .where((b) => b.status == BookingStatus.pendingApproval)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: venue == null
            ? const Text('Venue Staff Ops')
            : user.assignedVenues.length > 1
            ? DropdownButton<String>(
                value: venue.venueId,
                underline: const SizedBox.shrink(),
                items: user.assignedVenues
                    .map(
                      (v) => DropdownMenuItem(
                        value: v.venueId,
                        child: Text(v.venueName),
                      ),
                    )
                    .toList(),
                onChanged: (id) {
                  ref.read(selectedStaffVenueIdProvider.notifier).state = id;
                  _load();
                },
              )
            : Text(venue.venueName),
        actions: [
          if (canScan)
            IconButton(
              tooltip: 'Scan QR',
              icon: const Icon(Icons.qr_code_scanner_rounded),
              onPressed: () => context.push('/staff/scan'),
            ),
          IconButton(
            tooltip: 'Staff Profile',
            icon: const Icon(Icons.person_outline_rounded),
            onPressed: () => context.push('/staff/profile'),
          ),
        ],
      ),
      body: venue == null
          ? const EmptyStateView(
              icon: Icons.store_mall_directory_outlined,
              title: 'No venue assigned',
              subtitle:
                  'Ask your Venue Owner to assign you to one or more venues.',
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8,
                          children: [
                            Text(
                              'Bookings · ${VenueTimeHelper.formatDateShort(_selectedDate)}',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            if (pendingCount > 0)
                              StatusPill(
                                label: '$pendingCount pending',
                                icon: Icons.notifications_active_rounded,
                                background: BytColors.warningBg,
                                foreground: BytColors.warningFg,
                              ),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        icon: const Icon(
                          Icons.calendar_today_rounded,
                          size: 16,
                        ),
                        label: const Text('Change'),
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate:
                                DateTime.tryParse(_selectedDate) ??
                                DateTime.now(),
                            firstDate: DateTime.now().subtract(
                              const Duration(days: 7),
                            ),
                            lastDate: DateTime.now().add(
                              const Duration(days: 30),
                            ),
                          );
                          if (picked != null) {
                            setState(() {
                              _selectedDate =
                                  '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
                            });
                            await _load();
                          }
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : _error != null
                      ? RefreshIndicator(
                          onRefresh: _load,
                          child: ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              const SizedBox(height: 80),
                              ErrorRetryView(message: _error!, onRetry: _load),
                            ],
                          ),
                        )
                      : _bookings.isEmpty
                      ? RefreshIndicator(
                          onRefresh: _load,
                          child: ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: const [
                              SizedBox(height: 80),
                              EmptyStateView(
                                icon: Icons.event_available_rounded,
                                title: 'No bookings for this date',
                                subtitle: 'Pull down to refresh.',
                              ),
                            ],
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: _load,
                          child: ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(16),
                            itemCount: _bookings.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, i) {
                              final b = _bookings[i];
                              final (label, icon, bg, fg) = statusMeta(
                                b.status,
                              );
                              return Card(
                                child: ListTile(
                                  onTap: () => context
                                      .push('/staff/bookings/${b.id}', extra: b)
                                      .then((_) => _load(silent: true)),
                                  title: Text(
                                    b.bookingCode,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  subtitle: Text(
                                    VenueTimeHelper.formatTimeRange(
                                      b.startAt,
                                      b.endAt,
                                      b.venueTimezone,
                                    ),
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
            ),
      floatingActionButton: canScan
          ? FloatingActionButton.extended(
              onPressed: () => context.push('/staff/scan'),
              backgroundColor: BytColors.lime500,
              foregroundColor: BytColors.navy900,
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: const Text(
                'Scan QR',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            )
          : null,
    );
  }
}

class StaffBookingDetailScreen extends ConsumerStatefulWidget {
  const StaffBookingDetailScreen({
    required this.bookingId,
    this.initialBooking,
    super.key,
  });

  final String bookingId;
  final MarketplaceBooking? initialBooking;

  @override
  ConsumerState<StaffBookingDetailScreen> createState() =>
      _StaffBookingDetailScreenState();
}

class _StaffBookingDetailScreenState
    extends ConsumerState<StaffBookingDetailScreen> {
  MarketplaceBooking? _booking;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _booking = widget.initialBooking;
  }

  List<String> _permissionsForBooking(MarketplaceBooking b) {
    final auth = ref.read(authControllerProvider);
    if (auth is! AuthAuthenticated) return const [];
    final v = auth.user.assignedVenues
        .where((a) => a.venueId == b.venueId)
        .firstOrNull;
    return v?.permissions ?? const [];
  }

  Future<void> _run(Future<MarketplaceBooking> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final updated = await action();
      if (mounted) setState(() => _booking = updated);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openCompleteSheet(MarketplaceBooking b) async {
    final feeDeducted = b.reservationFeeStatus == 'PAID'
        ? b.reservationFeePaise
        : 0;
    final remaining = (b.totalPaise - feeDeducted).clamp(0, b.totalPaise);

    final result =
        await showModalBottomSheet<
          ({int collectedPaise, String method, String reason})
        >(
          context: context,
          isScrollControlled: true,
          builder: (_) =>
              CompleteCollectionSheet(expectedRemainingPaise: remaining),
        );
    if (result == null) return;

    await _run(
      () => ref
          .read(staffRepositoryProvider)
          .completeBooking(
            bookingId: b.id,
            actualCollectedPaise: result.collectedPaise,
            collectionMethod: result.method,
            varianceReason: result.reason,
          ),
    );
  }

  Future<void> _openRejectSheet(MarketplaceBooking b) async {
    final reasonCtrl = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Decline Booking Request'),
        content: TextField(
          controller: reasonCtrl,
          maxLength: 300,
          maxLines: 2,
          decoration: const InputDecoration(
            labelText: 'Reason (min 3 chars — 100% refund)',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: BytColors.dangerFg,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Decline'),
          ),
        ],
      ),
    );
    final reason = reasonCtrl.text.trim();
    reasonCtrl.dispose();
    if (confirmed != true) return;
    if (reason.length < 3) {
      if (mounted) {
        setState(() => _error = 'Please enter a reason (at least 3 chars).');
      }
      return;
    }
    await _run(
      () => ref
          .read(staffRepositoryProvider)
          .rejectBooking(bookingId: b.id, reason: reason),
    );
  }

  @override
  Widget build(BuildContext context) {
    final b = _booking;
    if (b == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Booking Details')),
        body: const EmptyStateView(
          icon: Icons.search_off_rounded,
          title: 'Booking not loaded',
          subtitle: 'Return to today’s schedule or scan the booking QR pass.',
        ),
      );
    }

    final perms = _permissionsForBooking(b);
    final (label, icon, bg, fg) = statusMeta(b.status);
    final feeDeducted = b.reservationFeeStatus == 'PAID'
        ? b.reservationFeePaise
        : 0;
    final canApprove =
        (perms.contains('bookings.approve') ||
            perms.contains('bookings.view')) &&
        b.status == BookingStatus.pendingApproval;
    final canCheckIn =
        perms.contains('checkin.qr') &&
        (b.status == BookingStatus.approved ||
            b.status == BookingStatus.attendanceConfirmed);
    final canComplete =
        perms.contains('collections.record') &&
        b.status == BookingStatus.checkedIn;
    final canNoShow =
        perms.contains('noshow.mark') &&
        (b.status == BookingStatus.approved ||
            b.status == BookingStatus.attendanceConfirmed);

    return Scaffold(
      appBar: AppBar(title: Text(b.bookingCode)),
      body: RefreshIndicator(
        onRefresh: () async {
          try {
            final list = await ref
                .read(staffRepositoryProvider)
                .fetchVenueBookings(venueId: b.venueId, date: b.businessDate);
            final match = list.where((x) => x.id == b.id).firstOrNull;
            if (match != null && mounted) {
              setState(() => _booking = match);
            }
          } on ApiException catch (e) {
            if (mounted) setState(() => _error = e.message);
          }
        },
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
            Text(
              '${VenueTimeHelper.formatDateShort(b.businessDate)} • '
              '${VenueTimeHelper.formatTimeRange(b.startAt, b.endAt, b.venueTimezone)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 14),
            PostpaidBreakdownCard(
              totalPaise: b.totalPaise,
              feePaise: feeDeducted,
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            if (canApprove) ...[
              BytLimeButton(
                label: 'Approve Booking',
                icon: Icons.check_circle_outline_rounded,
                isLoading: _busy,
                onPressed: () => _run(
                  () => ref.read(staffRepositoryProvider).approveBooking(b.id),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _busy ? null : () => _openRejectSheet(b),
                style: OutlinedButton.styleFrom(
                  foregroundColor: BytColors.dangerFg,
                ),
                icon: const Icon(Icons.cancel_outlined),
                label: const Text('Decline (100% Refund)'),
              ),
            ],
            if (canCheckIn)
              BytLimeButton(
                label: 'Check In Player',
                icon: Icons.check_circle_outline_rounded,
                isLoading: _busy,
                onPressed: () =>
                    _run(() => ref.read(staffRepositoryProvider).checkIn(b.id)),
              ),
            if (canComplete)
              BytLimeButton(
                label: 'Complete & Record Collection',
                icon: Icons.payments_outlined,
                isLoading: _busy,
                onPressed: () => _openCompleteSheet(b),
              ),
            if (canNoShow) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _busy
                    ? null
                    : () => _run(
                        () =>
                            ref.read(staffRepositoryProvider).markNoShow(b.id),
                      ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: BytColors.dangerFg,
                ),
                icon: const Icon(Icons.person_off_rounded),
                label: const Text('Mark No-Show'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Collection entry sheet enforcing mandatory variance reason whenever
/// actual collected amount differs from remaining booking balance.
class CompleteCollectionSheet extends StatefulWidget {
  const CompleteCollectionSheet({
    required this.expectedRemainingPaise,
    super.key,
  });

  final int expectedRemainingPaise;

  @override
  State<CompleteCollectionSheet> createState() =>
      _CompleteCollectionSheetState();
}

class _CompleteCollectionSheetState extends State<CompleteCollectionSheet> {
  late final TextEditingController _amountCtrl;
  final _reasonCtrl = TextEditingController();
  String _method = 'UPI';
  String? _error;

  @override
  void initState() {
    super.initState();
    _amountCtrl = TextEditingController(
      text: (widget.expectedRemainingPaise ~/ 100).toString(),
    );
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _reasonCtrl.dispose();
    super.dispose();
  }

  int? _parsePaise() {
    final raw = _amountCtrl.text.trim();
    final match = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$').firstMatch(raw);
    if (match == null) return null;
    final rupees = int.parse(match.group(1)!);
    final frac = (match.group(2) ?? '').padRight(2, '0');
    final paise = frac.isEmpty ? 0 : int.parse(frac);
    return rupees * 100 + paise;
  }

  void _submit() {
    final paise = _parsePaise();
    if (paise == null) {
      setState(() => _error = 'Enter a valid non-negative amount.');
      return;
    }
    final hasVariance = paise != widget.expectedRemainingPaise;
    final reason = _reasonCtrl.text.trim();
    if (hasVariance && reason.length < 3) {
      setState(
        () => _error = 'Reason is required when collected amount differs from remaining balance.',
      );
      return;
    }
    Navigator.pop(context, (
      collectedPaise: paise,
      method: _method,
      reason: reason,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final paise = _parsePaise() ?? widget.expectedRemainingPaise;
    final hasVariance = paise != widget.expectedRemainingPaise;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Record Actual Collection',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            'Expected remaining: ${MoneyFormatter.formatPaise(widget.expectedRemainingPaise)}',
            style: const TextStyle(color: BytColors.slate600, fontSize: 13),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() => _error = null),
            decoration: const InputDecoration(
              labelText: 'Actual collected (₹)',
              prefixText: '₹ ',
            ),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            initialValue: _method,
            items: const [
              DropdownMenuItem(value: 'UPI', child: Text('UPI')),
              DropdownMenuItem(value: 'CASH', child: Text('Cash')),
              DropdownMenuItem(value: 'CARD', child: Text('Card')),
              DropdownMenuItem(value: 'OTHER', child: Text('Other')),
            ],
            onChanged: (v) => setState(() => _method = v ?? 'UPI'),
          ),
          if (hasVariance) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _reasonCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Variance reason (mandatory)',
                hintText: 'e.g. Goodwill discount for lighting issue',
              ),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 14),
          BytLimeButton(label: 'Complete & Issue Receipt', onPressed: _submit),
        ],
      ),
    );
  }
}

class StaffProfileScreen extends ConsumerWidget {
  const StaffProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    final user = auth is AuthAuthenticated ? auth.user : null;
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Staff Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user != null) ...[
            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.badge_outlined)),
                title: Text(user.name ?? 'Staff'),
                subtitle: Text(user.email ?? ''),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Assigned Venues',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            for (final v in user.assignedVenues)
              Card(
                child: ListTile(
                  title: Text(v.venueName),
                  subtitle: Text(v.permissions.join(' · ')),
                ),
              ),
          ],
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.brightness_6_outlined),
              title: const Text('Appearance'),
              trailing: DropdownButton<ThemeMode>(
                value: themeMode,
                underline: const SizedBox.shrink(),
                items: const [
                  DropdownMenuItem(
                    value: ThemeMode.light,
                    child: Text('Light'),
                  ),
                  DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
                  DropdownMenuItem(
                    value: ThemeMode.system,
                    child: Text('System'),
                  ),
                ],
                onChanged: (m) {
                  if (m != null) {
                    ref.read(themeModeProvider.notifier).setMode(m);
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.logout_rounded),
            title: const Text('Sign Out'),
            onTap: () async {
              await ref.read(authControllerProvider.notifier).logout();
              if (context.mounted) context.go('/');
            },
          ),
        ],
      ),
    );
  }
}
