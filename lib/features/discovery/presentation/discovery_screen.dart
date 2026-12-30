import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/dio_client.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/time/venue_time_helper.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byp_logo.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../config/data/config_repository.dart';
import '../data/discovery_repository.dart';
import '../domain/venue_models.dart';

const _feeCopy = <String, String>{
  'NONE': 'Pay at ground',
  'OPTIONAL': 'Optional advance',
  'MANDATORY': 'Small advance',
};

class DiscoveryScreen extends ConsumerStatefulWidget {
  const DiscoveryScreen({super.key});

  @override
  ConsumerState<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends ConsumerState<DiscoveryScreen> {
  final _searchCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  void _applyFilter({
    String? query,
    String? city,
    String? amenity,
    String? sort,
  }) {
    final current = ref.read(discoveryFilterProvider);
    final nextAmenities = [...current.amenities];
    if (amenity != null) {
      if (nextAmenities.contains(amenity)) {
        nextAmenities.remove(amenity);
      } else {
        nextAmenities.add(amenity);
      }
    }
    ref.read(discoveryFilterProvider.notifier).state = current.copyWith(
      query: query,
      city: city,
      amenities: nextAmenities,
      sort: sort,
    );
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(platformConfigProvider).valueOrNull;
    final venuesAsync = ref.watch(venuesListProvider);
    final filter = ref.watch(discoveryFilterProvider);
    final isOnline = ref.watch(isOnlineProvider).valueOrNull ?? true;
    final enabledFilters =
        config?.discovery.enabledFilters ??
        const ['price', 'rating', 'amenities', 'sports'];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const BypLogoBadge(),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                config?.brandName ?? 'BookYourPlay',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'My Bookings',
            icon: const Icon(Icons.confirmation_num_outlined),
            onPressed: () => context.push('/bookings'),
          ),
          IconButton(
            tooltip: 'Profile',
            icon: const Icon(Icons.person_outline_rounded),
            onPressed: () => context.push('/profile'),
          ),
        ],
      ),
      body: Column(
        children: [
          if (!isOnline) const OfflineBanner(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (_) => setState(() {}),
                    onSubmitted: (v) => _applyFilter(query: v),
                    decoration: InputDecoration(
                      hintText: 'Search turfs or area',
                      prefixIcon: const Icon(Icons.search_rounded),
                      isDense: true,
                      suffixIcon: _searchCtrl.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close_rounded, size: 18),
                              onPressed: () {
                                _searchCtrl.clear();
                                _applyFilter(query: '');
                              },
                            )
                          : null,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _cityCtrl,
                    onSubmitted: (v) => _applyFilter(city: v),
                    decoration: const InputDecoration(
                      hintText: 'City',
                      prefixIcon: Icon(Icons.location_city_rounded, size: 18),
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('Top rated'),
                    selected: filter.sort == 'rating_desc',
                    onSelected: (_) => _applyFilter(sort: 'rating_desc'),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('Price: Low to high'),
                    selected: filter.sort == 'price_asc',
                    onSelected: (_) => _applyFilter(sort: 'price_asc'),
                  ),
                ),
                if (enabledFilters.contains('amenities'))
                  for (final am in const ['Floodlights', 'Parking'])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(am),
                        selected: filter.amenities.contains(am),
                        onSelected: (_) => _applyFilter(amenity: am),
                      ),
                    ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: venuesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(venuesListProvider);
                  try {
                    await ref.read(venuesListProvider.future);
                  } catch (_) {}
                },
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    const SizedBox(height: 80),
                    ErrorRetryView(
                      message: err.toString(),
                      onRetry: () => ref.invalidate(venuesListProvider),
                    ),
                  ],
                ),
              ),
              data: (venues) {
                if (venues.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(venuesListProvider);
                      try {
                        await ref.read(venuesListProvider.future);
                      } catch (_) {}
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const SizedBox(height: 80),
                        EmptyStateView(
                          icon: Icons.sports_cricket_rounded,
                          title: 'No grounds match your search',
                          subtitle: 'Try another area or clear your filters to see open slots.',
                          action: OutlinedButton(
                            onPressed: () {
                              _searchCtrl.clear();
                              _cityCtrl.clear();
                              ref.read(discoveryFilterProvider.notifier).state =
                                  const DiscoveryFilter();
                            },
                            child: const Text('Reset Filters'),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(venuesListProvider);
                    try {
                      await ref.read(venuesListProvider.future);
                    } catch (_) {}
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: venues.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (context, idx) =>
                        _VenueCard(venue: venues[idx]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _VenueCard extends StatelessWidget {
  const _VenueCard({required this.venue});
  final VenueSummary venue;

  String _formatQuickSlot(QuickSlotItem slot) {
    final s = VenueTimeHelper.toDisplayLocal(
      DateTime.parse(slot.startAtIso),
      slot.timezone,
    );
    final e = VenueTimeHelper.toDisplayLocal(
      DateTime.parse(slot.endAtIso),
      slot.timezone,
    );
    return '${VenueTimeHelper.formatClock12(s)} to ${VenueTimeHelper.formatClock12(e)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cover = venue.photos.isNotEmpty ? venue.photos.first : null;
    final splitPerPlayer = venue.startingPricePaise != null
        ? venue.startingPricePaise! ~/ 1200
        : null;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/venues/${venue.slug}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (cover != null && cover.startsWith('https://'))
                    Image.network(
                      cover,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        color: BytColors.navy900,
                        child: const Icon(
                          Icons.sports_cricket_rounded,
                          color: BytColors.lime400,
                          size: 42,
                        ),
                      ),
                    )
                  else
                    Container(
                      color: BytColors.navy900,
                      child: const Icon(
                        Icons.sports_cricket_rounded,
                        color: BytColors.lime400,
                        size: 42,
                      ),
                    ),
                  if (venue.openCountToday > 0)
                    Positioned(
                      left: 12,
                      bottom: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: BytColors.navy900.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: BytColors.lime400,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${venue.openCountToday} open today',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          venue.name,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      venue.ratingCount > 0
                          ? StatusPill(
                              label:
                                  '${venue.ratingAvg.toStringAsFixed(1)} (${venue.ratingCount})',
                              icon: Icons.star_rounded,
                              background: BytColors.limeTint,
                              foreground: BytColors.lime800,
                            )
                          : const StatusPill(
                              label: 'New',
                              icon: Icons.fiber_new_rounded,
                              background: BytColors.slate200,
                              foreground: BytColors.slate600,
                            ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 15,
                        color: BytColors.slate600,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          [
                            venue.locality,
                            venue.city,
                          ].where((s) => s.isNotEmpty).join(', '),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: BytColors.slate600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (venue.description.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      venue.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: BytColors.slate600,
                      ),
                    ),
                  ],
                  if (venue.quickSlots.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Next open slots',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: BytColors.slate600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: venue.quickSlots.map((slot) {
                        final uri = Uri(
                          path: '/venues/${venue.slug}',
                          queryParameters: {
                            'date': slot.businessDate,
                            'pkg': slot.packageId,
                            'slot': slot.startAtIso,
                          },
                        );
                        return ActionChip(
                          label: Text(
                            _formatQuickSlot(slot),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          visualDensity: VisualDensity.compact,
                          onPressed: () => context.push(uri.toString()),
                        );
                      }).toList(),
                    ),
                  ],
                  const Divider(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            venue.startingPricePaise != null
                                ? '${MoneyFormatter.formatPaise(venue.startingPricePaise!)}/hr'
                                : 'See rates',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                          Text(
                            splitPerPlayer != null
                                ? '~₹$splitPerPlayer/player · ${_feeCopy[venue.reservationFeeMode] ?? 'Pay at ground'}'
                                : (_feeCopy[venue.reservationFeeMode] ??
                                      'Pay at ground'),
                            style: const TextStyle(
                              fontSize: 11,
                              color: BytColors.slate600,
                            ),
                          ),
                        ],
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: BytColors.navy900,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(84, 40),
                        ),
                        onPressed: () => context.push('/venues/${venue.slug}'),
                        child: const Text('Book'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
