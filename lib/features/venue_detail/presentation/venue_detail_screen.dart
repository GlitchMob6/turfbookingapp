import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/time/venue_time_helper.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../booking/data/booking_repository.dart';
import '../../booking/domain/booking_models.dart';
import '../../discovery/data/discovery_repository.dart';
import '../../discovery/domain/venue_models.dart';
import '../domain/slot_selection.dart';

class VenueDetailScreen extends ConsumerStatefulWidget {
  const VenueDetailScreen({
    required this.idOrSlug,
    this.initialDate,
    this.initialPkgId,
    this.initialSlotIso,
    super.key,
  });
  final String idOrSlug;
  final String? initialDate;
  final String? initialPkgId;
  final String? initialSlotIso;

  @override
  ConsumerState<VenueDetailScreen> createState() => _VenueDetailScreenState();
}

class _VenueDetailScreenState extends ConsumerState<VenueDetailScreen>
    with WidgetsBindingObserver {
  String? _selectedDate;
  String? _selectedPackageId;
  SlotRange? _selectedRange;
  VenueAvailability? _availability;
  MarketplaceQuote? _quote;
  bool _loadingAvail = false;
  bool _loadingQuote = false;
  int _quoteSeq = 0;
  bool _preselectApplied = false;
  String? _quoteError;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _pollTimer = Timer.periodic(
      const Duration(seconds: 15),
      (_) => _refreshAvailability(silent: true),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pollTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshAvailability(silent: true);
    }
  }

  Future<void> _refreshAvailability({bool silent = false}) async {
    final date = _selectedDate;
    if (date == null) return;
    if (!silent && mounted) setState(() => _loadingAvail = true);
    try {
      final avail = await ref
          .read(discoveryRepositoryProvider)
          .fetchAvailability(widget.idOrSlug, date);
      if (!mounted) return;
      setState(() {
        _availability = avail;
        // Clear selection if a live refresh shows any picked slot is no longer open
        final currentRange = _selectedRange;
        final pkgId = _selectedPackageId;
        if (currentRange != null && pkgId != null) {
          final pkg = avail.packages.where((p) => p.id == pkgId).firstOrNull;
          if (pkg == null || currentRange.endIdx >= pkg.slotStatuses.length) {
            _selectedRange = null;
            _quote = null;
          } else {
            final stillOpen = [
              for (var i = currentRange.startIdx; i <= currentRange.endIdx; i++)
                SlotStatus.fromWire(pkg.slotStatuses[i]) ==
                    SlotStatus.available,
            ].every((ok) => ok);
            if (!stillOpen) {
              _selectedRange = null;
              _quote = null;
            }
          }
        }
      });
    } catch (_) {
      // Keep last known grid during silent poll failure
    } finally {
      if (!silent && mounted) setState(() => _loadingAvail = false);
    }
  }

  Future<void> _loadQuote(VenueDetailPayload venue) async {
    final avail = _availability;
    final pkgId = _selectedPackageId;
    final range = _selectedRange;
    final seq = ++_quoteSeq;
    if (avail == null || pkgId == null || range == null) {
      setState(() {
        _quote = null;
        _quoteError = null;
        _loadingQuote = false;
      });
      return;
    }
    setState(() {
      _loadingQuote = true;
      _quoteError = null;
    });
    final startIso = avail.slotsMeta[range.startIdx].startAtIso;
    final endIso = avail.slotsMeta[range.endIdx].endAtIso;
    try {
      final q = await ref
          .read(bookingRepositoryProvider)
          .fetchQuote(
            venueId: venue.id,
            packageId: pkgId,
            businessDate: avail.businessDate,
            startAtIso: startIso,
            endAtIso: endIso,
          );
      if (mounted && seq == _quoteSeq) {
        setState(() {
          _quote = q;
          _quoteError = null;
          _loadingQuote = false;
        });
      }
    } catch (e) {
      if (mounted && seq == _quoteSeq) {
        setState(() {
          _quote = null;
          _quoteError = e.toString().replaceFirst('Exception: ', '');
          _loadingQuote = false;
        });
      }
    }
  }

  void _onSlotTap(VenueDetailPayload venue, PackageAvailability pkg, int idx) {
    final statuses = pkg.slotStatuses.map(SlotStatus.fromWire).toList();
    final bounds = resolveSlotBounds(
      slotStepMinutes: venue.policies.slotStepMinutes,
      minBookingMinutes: venue.policies.minBookingMinutes,
      maxBookingMinutes: venue.policies.maxBookingMinutes,
    );
    final next = computeNextSlotSelection(
      statuses: statuses,
      current: _selectedRange,
      tappedIdx: idx,
      minSlots: bounds.minSlots,
      maxSlots: bounds.maxSlots,
    );
    if (next == _selectedRange) return;
    setState(() {
      _selectedRange = next;
      if (next == null) _quote = null;
    });
    _loadQuote(venue);
  }

  void _adjustDuration(
    VenueDetailPayload venue,
    PackageAvailability pkg,
    int deltaSlots,
  ) {
    final statuses = pkg.slotStatuses.map(SlotStatus.fromWire).toList();
    final bounds = resolveSlotBounds(
      slotStepMinutes: venue.policies.slotStepMinutes,
      minBookingMinutes: venue.policies.minBookingMinutes,
      maxBookingMinutes: venue.policies.maxBookingMinutes,
    );
    final next = adjustSlotSelection(
      statuses: statuses,
      current: _selectedRange,
      deltaSlots: deltaSlots,
      minSlots: bounds.minSlots,
      maxSlots: bounds.maxSlots,
    );
    if (next == _selectedRange) return;
    setState(() => _selectedRange = next);
    _loadQuote(venue);
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(venueDetailProvider(widget.idOrSlug));

    return detailAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, _) => Scaffold(
        appBar: AppBar(),
        body: ErrorRetryView(
          message: err.toString(),
          onRetry: () => ref.invalidate(venueDetailProvider(widget.idOrSlug)),
        ),
      ),
      data: (venue) {
        if (_selectedPackageId == null && venue.packages.isNotEmpty) {
          final match = widget.initialPkgId != null
              ? venue.packages
                    .where((p) => p.id == widget.initialPkgId)
                    .firstOrNull
              : null;
          _selectedPackageId = match?.id ?? venue.packages.first.id;
        }
        if (_selectedDate == null) {
          if (widget.initialDate != null &&
              RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(widget.initialDate!)) {
            _selectedDate = widget.initialDate;
          } else {
            final today = DateTime.now().toUtc().add(
              const Duration(hours: 5, minutes: 30),
            );
            _selectedDate =
                '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
          }
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            await _refreshAvailability();
            if (!_preselectApplied &&
                widget.initialSlotIso != null &&
                _availability != null &&
                _selectedPackageId != null) {
              _preselectApplied = true;
              final targetInstant = DateTime.tryParse(widget.initialSlotIso!)
                  ?.toUtc();
              final idx = _availability!.slotsMeta.indexWhere((s) {
                if (s.startAtIso == widget.initialSlotIso) return true;
                if (targetInstant == null) return false;
                final slotInstant = DateTime.tryParse(s.startAtIso)?.toUtc();
                return slotInstant != null &&
                    slotInstant.isAtSameMomentAs(targetInstant);
              });
              final pkg = _availability!.packages
                  .where((p) => p.id == _selectedPackageId)
                  .firstOrNull;
              if (idx != -1 &&
                  pkg != null &&
                  SlotStatus.fromWire(pkg.slotStatuses[idx]) ==
                      SlotStatus.available) {
                _onSlotTap(venue, pkg, idx);
              }
            }
          });
        }

        final selectedPkg = venue.packages
            .where((p) => p.id == _selectedPackageId)
            .firstOrNull;
        final pkgAvail = _availability?.packages
            .where((p) => p.id == _selectedPackageId)
            .firstOrNull;

        return Scaffold(
          appBar: AppBar(title: Text(venue.name)),
          body: RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(venueDetailProvider(widget.idOrSlug));
              await Future.wait([
                ref
                    .read(venueDetailProvider(widget.idOrSlug).future)
                    .catchError((_) => venue),
                _refreshAvailability(),
              ]);
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                if (venue.photos.isNotEmpty &&
                    venue.photos.first.startsWith('https://')) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.network(
                        venue.photos.first,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          color: BytColors.navy900,
                          child: const Icon(
                            Icons.sports_cricket_rounded,
                            color: BytColors.lime400,
                            size: 48,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Row(
                  children: [
                    StatusPill(
                      label:
                          '${venue.ratingAvg.toStringAsFixed(1)} (${venue.ratingCount} verified)',
                      icon: Icons.star_rounded,
                      background: BytColors.limeTint,
                      foreground: BytColors.lime800,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      VenueTimeHelper.timezoneAbbrev(venue.timezone),
                      style: const TextStyle(
                        fontSize: 12,
                        color: BytColors.slate600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(venue.description),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    if ((venue.googleMapsUrl != null &&
                            venue.googleMapsUrl!.isNotEmpty) ||
                        (venue.lat != null && venue.lng != null))
                      OutlinedButton.icon(
                        onPressed: () => launchUrl(
                          Uri.parse(
                            (venue.googleMapsUrl != null &&
                                    venue.googleMapsUrl!.isNotEmpty)
                                ? venue.googleMapsUrl!
                                : 'https://www.google.com/maps/search/?api=1&query=${venue.lat},${venue.lng}',
                          ),
                          mode: LaunchMode.externalApplication,
                        ),
                        icon: const Icon(Icons.directions_rounded, size: 18),
                        label: const Text('Open in Google Maps'),
                      ),
                    if (venue.supportPhone.isNotEmpty)
                      OutlinedButton.icon(
                        onPressed: () =>
                            launchUrl(Uri.parse('tel:${venue.supportPhone}')),
                        icon: const Icon(Icons.call_rounded, size: 18),
                        label: const Text('Call Venue'),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                const Card(
                  color: BytColors.pendingBg,
                  child: Padding(
                    padding: EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Manual Approval & Refund Policy',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: BytColors.pendingFg,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          AppStrings.approvalRequiredNotice,
                          style: TextStyle(
                            fontSize: 12,
                            color: BytColors.pendingFg,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Default cancellation refund: >24h = 100%, 4–24h = 50%, <4h = 0%. ${AppStrings.postpaidNote}',
                          style: TextStyle(
                            fontSize: 12,
                            color: BytColors.pendingFg,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Choose Package / Resource',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: venue.packages.map((p) {
                    final selected = p.id == _selectedPackageId;
                    final alreadyWhole = p.name.toLowerCase().contains(
                      'whole venue',
                    );
                    return ChoiceChip(
                      label: Text(
                        p.isWholeVenue
                            ? (alreadyWhole
                                  ? p.name
                                  : '${p.name} (Whole Venue)')
                            : '${p.name} (${p.resourceIds.length} res.)',
                      ),
                      selected: selected,
                      onSelected: (_) {
                        setState(() {
                          _selectedPackageId = p.id;
                          _selectedRange = null;
                          _quote = null;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                if (_availability != null) ...[
                  SizedBox(
                    height: 44,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: _availability!.bookableDates.map((d) {
                        final isSel = d == _selectedDate;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(VenueTimeHelper.formatDateShort(d)),
                            selected: isSel,
                            onSelected: (_) {
                              setState(() {
                                _selectedDate = d;
                                _selectedRange = null;
                                _quote = null;
                              });
                              _refreshAvailability();
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Select Slot (live · 15s refresh)',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (_loadingAvail)
                      const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                  ],
                ),
                if (_quoteError != null) ...[
                  const SizedBox(height: 8),
                  Card(
                    color: BytColors.dangerBg,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        _quoteError!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: BytColors.dangerFg,
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                if (pkgAvail != null && _availability != null)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(pkgAvail.slotStatuses.length, (i) {
                      final st = SlotStatus.fromWire(pkgAvail.slotStatuses[i]);
                      final meta = _availability!.slotsMeta[i];
                      final isSelected = _selectedRange?.contains(i) ?? false;
                      final startLocal = VenueTimeHelper.toDisplayLocal(
                        DateTime.parse(meta.startAtIso),
                        venue.timezone,
                      );
                      final endLocal = VenueTimeHelper.toDisplayLocal(
                        DateTime.parse(meta.endAtIso),
                        venue.timezone,
                      );
                      final label = formatSlotBlockLabel(startLocal, endLocal);

                      final isDark =
                          Theme.of(context).brightness == Brightness.dark;
                      final bgColor = isSelected
                          ? (isDark ? BytColors.lime400 : BytColors.lime500)
                          : switch (st) {
                              SlotStatus.available =>
                                isDark
                                    ? const Color(0xFF1A2E05)
                                    : BytColors.limeTint,
                              SlotStatus.pendingApproval =>
                                isDark
                                    ? const Color(0xFF172554)
                                    : BytColors.pendingBg,
                              SlotStatus.pendingPayment =>
                                isDark
                                    ? const Color(0xFF422006)
                                    : BytColors.warningBg,
                              _ =>
                                isDark
                                    ? const Color(0xFF1E293B)
                                    : BytColors.slate200,
                            };
                      final fgColor = isSelected
                          ? BytColors.navy900
                          : switch (st) {
                              SlotStatus.available =>
                                isDark
                                    ? const Color(0xFFBEF264)
                                    : BytColors.lime800,
                              SlotStatus.pendingApproval =>
                                isDark
                                    ? const Color(0xFF93C5FD)
                                    : BytColors.pendingFg,
                              SlotStatus.pendingPayment =>
                                isDark
                                    ? const Color(0xFFFDE047)
                                    : BytColors.warningFg,
                              _ =>
                                isDark
                                    ? const Color(0xFF64748B)
                                    : BytColors.slate600,
                            };

                      final slotRateObj = i < pkgAvail.slotRates.length
                          ? pkgAvail.slotRates[i]
                          : null;
                      final baseRate = slotRateObj?.ratePerHourPaise ?? 0;
                      final effectiveSlotPaise =
                          (slotRateObj?.effectiveSlotPricePaise ?? 0) > 0
                          ? slotRateObj!.effectiveSlotPricePaise
                          : ((baseRate * venue.policies.slotStepMinutes) / 60)
                                .round();
                      final slotPriceLabel = effectiveSlotPaise > 0
                          ? (venue.policies.slotStepMinutes == 60
                                ? '${MoneyFormatter.formatPaise(effectiveSlotPaise)}/hr'
                                : '${MoneyFormatter.formatPaise(effectiveSlotPaise)}/${venue.policies.slotStepMinutes}m')
                          : 'No rate';
                      final canTap =
                          st == SlotStatus.available && effectiveSlotPaise > 0;

                      return InkWell(
                        onTap: canTap
                            ? () => _onSlotTap(venue, pkgAvail, i)
                            : null,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          width: 142,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(10),
                            border: isSelected
                                ? Border.all(color: Colors.white, width: 1.5)
                                : null,
                          ),
                          child: Column(
                            children: [
                              Text(
                                label,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: fgColor,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                isSelected
                                    ? 'Picked'
                                    : switch (st) {
                                        SlotStatus.available => slotPriceLabel,
                                        SlotStatus.pendingApproval => 'Pending',
                                        SlotStatus.pendingPayment => 'Held',
                                        SlotStatus.booked => 'Booked',
                                        SlotStatus.blocked => 'Closed',
                                        SlotStatus.past => 'Past',
                                      },
                                style: TextStyle(fontSize: 10, color: fgColor),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                if (venue.recentReviews.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text(
                    'Verified Reviews',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  for (final r in venue.recentReviews.take(5))
                    Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.star_rounded,
                          color: BytColors.lime600,
                        ),
                        title: Text('${r.rating} / 5'),
                        subtitle: Text(
                          r.comment.isEmpty ? 'Verified stay' : r.comment,
                        ),
                      ),
                    ),
                ],
              ],
            ),
          ),
          bottomNavigationBar:
              ((_quote != null || _loadingQuote) &&
                  _selectedRange != null &&
                  selectedPkg != null &&
                  pkgAvail != null &&
                  _availability != null)
              ? Builder(
                  builder: (context) {
                    final range = _selectedRange!;
                    final stepLabel = formatStepLabel(
                      venue.policies.slotStepMinutes,
                    );
                    final startLocal = VenueTimeHelper.toDisplayLocal(
                      DateTime.parse(
                        _availability!.slotsMeta[range.startIdx].startAtIso,
                      ),
                      venue.timezone,
                    );
                    final endLocal = VenueTimeHelper.toDisplayLocal(
                      DateTime.parse(
                        _availability!.slotsMeta[range.endIdx].endAtIso,
                      ),
                      venue.timezone,
                    );
                    final rangeText = formatSlotBlockLabel(
                      startLocal,
                      endLocal,
                    );
                    final durationMins =
                        _quote?.durationMinutes ??
                        (range.count * venue.policies.slotStepMinutes);
                    final hrs = (durationMins / 60).toStringAsFixed(
                      durationMins % 60 == 0 ? 0 : 1,
                    );
                    final firstRate = range.startIdx < pkgAvail.slotRates.length
                        ? pkgAvail.slotRates[range.startIdx]
                        : null;
                    final factor = firstRate?.resourceFactor ?? 1;
                    final breakdownNote = factor > 1 && firstRate != null
                        ? '$factor grounds × ${MoneyFormatter.formatPaise(firstRate.ratePerHourPaise)}/hr'
                        : (_quote?.suggestedReservationFeePaise ?? 0) > 0
                        ? 'Fee ${MoneyFormatter.formatPaise(_quote!.suggestedReservationFeePaise)} deducted at venue'
                        : 'Postpaid • tap later slot or + to extend';
                    return Container(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                      color: BytColors.navy900,
                      child: SafeArea(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '$rangeText · $hrs hr',
                                  style: const TextStyle(
                                    color: BytColors.lime400,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    fontFeatures: [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    IconButton(
                                      tooltip: 'Minus $stepLabel',
                                      onPressed: () =>
                                          _adjustDuration(venue, pkgAvail, -1),
                                      icon: const Icon(
                                        Icons.remove_circle_outline_rounded,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    Text(
                                      stepLabel,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 11,
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: 'Plus $stepLabel',
                                      onPressed: () =>
                                          _adjustDuration(venue, pkgAvail, 1),
                                      icon: const Icon(
                                        Icons.add_circle_outline_rounded,
                                        color: BytColors.lime400,
                                        size: 20,
                                      ),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _loadingQuote || _quote == null
                                            ? 'Calculating...'
                                            : '${MoneyFormatter.formatPaise(_quote!.totalPaise)} total',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                          fontFeatures: [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        breakdownNote,
                                        style: const TextStyle(
                                          color: BytColors.slate400,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                BytLimeButton(
                                  label: 'Request Booking',
                                  isLoading: _loadingQuote,
                                  onPressed: _quote == null
                                      ? null
                                      : () {
                                          final s = _availability!
                                              .slotsMeta[range.startIdx]
                                              .startAtIso;
                                          final e = _availability!
                                              .slotsMeta[range.endIdx]
                                              .endAtIso;
                                          context.push(
                                            '/venues/${venue.id}/request'
                                            '?packageId=${selectedPkg.id}'
                                            '&date=${_availability!.businessDate}'
                                            '&startAt=${Uri.encodeComponent(s)}'
                                            '&endAt=${Uri.encodeComponent(e)}',
                                          );
                                        },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              : null,
        );
      },
    );
  }
}
