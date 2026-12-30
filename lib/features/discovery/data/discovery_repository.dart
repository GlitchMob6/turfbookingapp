import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/dio_client.dart';
import '../domain/venue_models.dart';

class DiscoveryFilter {
  const DiscoveryFilter({
    this.query = '',
    this.city = '',
    this.sport = '',
    this.minRating,
    this.amenities = const [],
    this.sort = 'rating_desc',
  });

  final String query;
  final String city;
  final String sport;
  final double? minRating;
  final List<String> amenities;
  final String sort;

  DiscoveryFilter copyWith({
    String? query,
    String? city,
    String? sport,
    double? minRating,
    List<String>? amenities,
    String? sort,
  }) => DiscoveryFilter(
    query: query ?? this.query,
    city: city ?? this.city,
    sport: sport ?? this.sport,
    minRating: minRating ?? this.minRating,
    amenities: amenities ?? this.amenities,
    sort: sort ?? this.sort,
  );
}

class DiscoveryRepository {
  DiscoveryRepository(this._dio);
  final Dio _dio;

  Future<List<VenueSummary>> searchVenues(DiscoveryFilter filter) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        ApiPaths.venues,
        queryParameters: {
          if (filter.query.trim().isNotEmpty) 'q': filter.query.trim(),
          if (filter.city.trim().isNotEmpty) 'city': filter.city.trim(),
          if (filter.sport.trim().isNotEmpty) 'sport': filter.sport.trim(),
          if (filter.minRating != null) 'minRating': filter.minRating,
          if (filter.amenities.isNotEmpty)
            'amenities': filter.amenities.join(','),
          'includeQuickSlots': 'true',
          'sort': filter.sort,
        },
      );
      final items = (res.data?['items'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(VenueSummary.fromJson)
          .toList();
      return items;
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<VenueDetailPayload> fetchVenueDetail(String idOrSlug) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        ApiPaths.venueDetail(idOrSlug),
      );
      final data = res.data!;
      final venue = data['venue'] as Map<String, dynamic>;
      return VenueDetailPayload.fromJson({
        ...venue,
        'resources': data['resources'] ?? const [],
        'packages': data['packages'] ?? const [],
        'recentReviews': data['recentReviews'] ?? const [],
      });
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<VenueAvailability> fetchAvailability(
    String idOrSlug,
    String date,
  ) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        ApiPaths.venueAvailability(idOrSlug),
        queryParameters: {'date': date},
      );
      return VenueAvailability.fromJson(res.data!);
    } catch (e) {
      throw mapDioError(e);
    }
  }
}

final discoveryRepositoryProvider = Provider<DiscoveryRepository>(
  (ref) => DiscoveryRepository(ref.watch(apiClientProvider)),
);

final discoveryFilterProvider = StateProvider<DiscoveryFilter>(
  (ref) => const DiscoveryFilter(),
);

final venuesListProvider = FutureProvider<List<VenueSummary>>((ref) {
  final filter = ref.watch(discoveryFilterProvider);
  return ref.watch(discoveryRepositoryProvider).searchVenues(filter);
});

final venueDetailProvider = FutureProvider.family<VenueDetailPayload, String>((
  ref,
  idOrSlug,
) {
  return ref.watch(discoveryRepositoryProvider).fetchVenueDetail(idOrSlug);
});
