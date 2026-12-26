import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/dio_client.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../config/data/config_repository.dart';
import '../data/discovery_repository.dart';
import '../domain/venue_models.dart';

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

  void _applyFilter({String? query, String? city, String? amenity}) {
    final current = ref.read(discoveryFilterProvider);
    var nextAmenities = [...current.amenities];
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
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: BytColors.navy900,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                config?.shortName ?? 'BYT',
                style: const TextStyle(
                  color: BytColors.lime400,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                config?.brandName ?? 'Bookyourplace',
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
                    onSubmitted: (v) => _applyFilter(query: v),
                    decoration: InputDecoration(
                      hintText: 'Search venues or locality',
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
                const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: StatusPill(
                    label: 'Highest Rated',
                    icon: Icons.star_rounded,
                    background: BytColors.limeTint,
                    foreground: BytColors.lime800,
                  ),
                ),
                if (enabledFilters.contains('amenities')) ...[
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
                if (enabledFilters.contains('sports'))
                  const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Chip(label: Text('Cricket')),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: venuesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => ErrorRetryView(
                message: err.toString(),
                onRetry: () => ref.invalidate(venuesListProvider),
              ),
              data: (venues) {
                if (venues.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.sports_cricket_rounded,
                    title: 'No venues found',
                    subtitle: 'Try clearing your search or entering another city/locality.',
                    action: OutlinedButton(
                      onPressed: () {
                        _searchCtrl.clear();
                        _cityCtrl.clear();
                        ref.read(discoveryFilterProvider.notifier).state =
                            const DiscoveryFilter();
                      },
                      child: const Text('Reset Filters'),
                    ),
                  );
                }
                return RefreshIndicator(
                  onRefresh: () async => ref.invalidate(venuesListProvider),
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: venues.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/venues/${venue.slug}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(venue.name, style: theme.textTheme.titleLarge),
                  ),
                  StatusPill(
                    label:
                        '${venue.ratingAvg.toStringAsFixed(1)} (${venue.ratingCount})',
                    icon: Icons.star_rounded,
                    background: BytColors.limeTint,
                    foreground: BytColors.lime800,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 16,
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
              if (venue.amenities.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: venue.amenities
                      .take(4)
                      .map(
                        (a) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.outline.withValues(
                              alpha: 0.35,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(a, style: const TextStyle(fontSize: 11)),
                        ),
                      )
                      .toList(),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    venue.startingPricePaise != null
                        ? 'From ${MoneyFormatter.formatPaise(venue.startingPricePaise!)}/hr'
                        : 'View packages',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                  Text(
                    'Requires approval (~${venue.approvalDeadlineMinutes}m)',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: BytColors.lime700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
