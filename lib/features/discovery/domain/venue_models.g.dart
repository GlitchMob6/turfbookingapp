// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'venue_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuickSlotItem _$QuickSlotItemFromJson(Map<String, dynamic> json) =>
    _QuickSlotItem(
      venueId: json['venueId'] as String,
      venueSlug: json['venueSlug'] as String,
      packageId: json['packageId'] as String,
      packageName: json['packageName'] as String? ?? '',
      businessDate: json['businessDate'] as String,
      startAtIso: json['startAtIso'] as String,
      endAtIso: json['endAtIso'] as String,
      ratePerHourPaise: (json['ratePerHourPaise'] as num?)?.toInt() ?? 0,
      isPeak: json['isPeak'] as bool? ?? false,
      timezone: json['timezone'] as String? ?? 'Asia/Kolkata',
    );

Map<String, dynamic> _$QuickSlotItemToJson(_QuickSlotItem instance) =>
    <String, dynamic>{
      'venueId': instance.venueId,
      'venueSlug': instance.venueSlug,
      'packageId': instance.packageId,
      'packageName': instance.packageName,
      'businessDate': instance.businessDate,
      'startAtIso': instance.startAtIso,
      'endAtIso': instance.endAtIso,
      'ratePerHourPaise': instance.ratePerHourPaise,
      'isPeak': instance.isPeak,
      'timezone': instance.timezone,
    };

_VenueSummary _$VenueSummaryFromJson(
  Map<String, dynamic> json,
) => _VenueSummary(
  id: json['id'] as String,
  slug: json['slug'] as String,
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  city: json['city'] as String? ?? '',
  locality: json['locality'] as String? ?? '',
  address: json['address'] as String? ?? '',
  timezone: json['timezone'] as String? ?? 'Asia/Kolkata',
  photos:
      (json['photos'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  amenities:
      (json['amenities'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  sports:
      (json['sports'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  ratingAvg: (json['ratingAvg'] as num?)?.toDouble() ?? 0,
  ratingCount: (json['ratingCount'] as num?)?.toInt() ?? 0,
  startingPricePaise: (json['startingPricePaise'] as num?)?.toInt(),
  reservationFeeMode: json['reservationFeeMode'] as String? ?? 'OPTIONAL',
  approvalDeadlineMinutes:
      (json['approvalDeadlineMinutes'] as num?)?.toInt() ?? 15,
  openCountToday: (json['openCountToday'] as num?)?.toInt() ?? 0,
  quickSlots:
      (json['quickSlots'] as List<dynamic>?)
          ?.map((e) => QuickSlotItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  distanceKm: (json['distanceKm'] as num?)?.toDouble(),
);

Map<String, dynamic> _$VenueSummaryToJson(_VenueSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
      'description': instance.description,
      'city': instance.city,
      'locality': instance.locality,
      'address': instance.address,
      'timezone': instance.timezone,
      'photos': instance.photos,
      'amenities': instance.amenities,
      'sports': instance.sports,
      'ratingAvg': instance.ratingAvg,
      'ratingCount': instance.ratingCount,
      'startingPricePaise': instance.startingPricePaise,
      'reservationFeeMode': instance.reservationFeeMode,
      'approvalDeadlineMinutes': instance.approvalDeadlineMinutes,
      'openCountToday': instance.openCountToday,
      'quickSlots': instance.quickSlots,
      'distanceKm': instance.distanceKm,
    };

_VenueResource _$VenueResourceFromJson(Map<String, dynamic> json) =>
    _VenueResource(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      resourceType: json['resourceType'] as String? ?? 'GROUND',
      surfaceType: json['surfaceType'] as String? ?? '',
      dimensions: json['dimensions'] as String? ?? '',
    );

Map<String, dynamic> _$VenueResourceToJson(_VenueResource instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'resourceType': instance.resourceType,
      'surfaceType': instance.surfaceType,
      'dimensions': instance.dimensions,
    };

_VenuePackage _$VenuePackageFromJson(Map<String, dynamic> json) =>
    _VenuePackage(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      isWholeVenue: json['isWholeVenue'] as bool? ?? false,
      bundleMultiplier: (json['bundleMultiplier'] as num?)?.toDouble() ?? 1.0,
      resourceIds:
          (json['resourceIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$VenuePackageToJson(_VenuePackage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'description': instance.description,
      'isWholeVenue': instance.isWholeVenue,
      'bundleMultiplier': instance.bundleMultiplier,
      'resourceIds': instance.resourceIds,
    };

_CancelTier _$CancelTierFromJson(Map<String, dynamic> json) => _CancelTier(
  minHoursBefore: (json['minHoursBefore'] as num).toInt(),
  refundPercent: (json['refundPercent'] as num).toInt(),
);

Map<String, dynamic> _$CancelTierToJson(_CancelTier instance) =>
    <String, dynamic>{
      'minHoursBefore': instance.minHoursBefore,
      'refundPercent': instance.refundPercent,
    };

_VenuePolicies _$VenuePoliciesFromJson(Map<String, dynamic> json) =>
    _VenuePolicies(
      advanceBookingDays: (json['advanceBookingDays'] as num?)?.toInt() ?? 7,
      slotStepMinutes: (json['slotStepMinutes'] as num?)?.toInt() ?? 60,
      minBookingMinutes: (json['minBookingMinutes'] as num?)?.toInt() ?? 60,
      maxBookingMinutes: (json['maxBookingMinutes'] as num?)?.toInt() ?? 360,
      lateArrivalGraceMinutes:
          (json['lateArrivalGraceMinutes'] as num?)?.toInt() ?? 15,
      approvalDeadlineMinutes:
          (json['approvalDeadlineMinutes'] as num?)?.toInt() ?? 15,
      reservationFeeMode: json['reservationFeeMode'] as String? ?? 'OPTIONAL',
      cancelPolicy:
          (json['cancelPolicy'] as List<dynamic>?)
              ?.map((e) => CancelTier.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$VenuePoliciesToJson(_VenuePolicies instance) =>
    <String, dynamic>{
      'advanceBookingDays': instance.advanceBookingDays,
      'slotStepMinutes': instance.slotStepMinutes,
      'minBookingMinutes': instance.minBookingMinutes,
      'maxBookingMinutes': instance.maxBookingMinutes,
      'lateArrivalGraceMinutes': instance.lateArrivalGraceMinutes,
      'approvalDeadlineMinutes': instance.approvalDeadlineMinutes,
      'reservationFeeMode': instance.reservationFeeMode,
      'cancelPolicy': instance.cancelPolicy,
    };

_VerifiedReview _$VerifiedReviewFromJson(Map<String, dynamic> json) =>
    _VerifiedReview(
      id: json['id'] as String,
      rating: (json['rating'] as num).toInt(),
      comment: json['comment'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$VerifiedReviewToJson(_VerifiedReview instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rating': instance.rating,
      'comment': instance.comment,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_VenueDetailPayload _$VenueDetailPayloadFromJson(
  Map<String, dynamic> json,
) => _VenueDetailPayload(
  id: json['id'] as String,
  slug: json['slug'] as String,
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  address: json['address'] as String? ?? '',
  city: json['city'] as String? ?? '',
  locality: json['locality'] as String? ?? '',
  googleMapsUrl: json['googleMapsUrl'] as String?,
  lat: (json['lat'] as num?)?.toDouble(),
  lng: (json['lng'] as num?)?.toDouble(),
  timezone: json['timezone'] as String? ?? 'Asia/Kolkata',
  supportPhone: json['supportPhone'] as String? ?? '',
  photos:
      (json['photos'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  amenities:
      (json['amenities'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  ratingAvg: (json['ratingAvg'] as num?)?.toDouble() ?? 0,
  ratingCount: (json['ratingCount'] as num?)?.toInt() ?? 0,
  policies: json['policies'] == null
      ? const VenuePolicies()
      : VenuePolicies.fromJson(json['policies'] as Map<String, dynamic>),
  resources:
      (json['resources'] as List<dynamic>?)
          ?.map((e) => VenueResource.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  packages:
      (json['packages'] as List<dynamic>?)
          ?.map((e) => VenuePackage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  recentReviews:
      (json['recentReviews'] as List<dynamic>?)
          ?.map((e) => VerifiedReview.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$VenueDetailPayloadToJson(_VenueDetailPayload instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'city': instance.city,
      'locality': instance.locality,
      'googleMapsUrl': instance.googleMapsUrl,
      'lat': instance.lat,
      'lng': instance.lng,
      'timezone': instance.timezone,
      'supportPhone': instance.supportPhone,
      'photos': instance.photos,
      'amenities': instance.amenities,
      'ratingAvg': instance.ratingAvg,
      'ratingCount': instance.ratingCount,
      'policies': instance.policies,
      'resources': instance.resources,
      'packages': instance.packages,
      'recentReviews': instance.recentReviews,
    };

_AvailabilitySlotMeta _$AvailabilitySlotMetaFromJson(
  Map<String, dynamic> json,
) => _AvailabilitySlotMeta(
  offsetMinutes: (json['offsetMinutes'] as num).toInt(),
  startAtIso: json['startAtIso'] as String,
  endAtIso: json['endAtIso'] as String,
  isPast: json['isPast'] as bool,
);

Map<String, dynamic> _$AvailabilitySlotMetaToJson(
  _AvailabilitySlotMeta instance,
) => <String, dynamic>{
  'offsetMinutes': instance.offsetMinutes,
  'startAtIso': instance.startAtIso,
  'endAtIso': instance.endAtIso,
  'isPast': instance.isPast,
};

_PackageSlotRate _$PackageSlotRateFromJson(Map<String, dynamic> json) =>
    _PackageSlotRate(
      offsetMinutes: (json['offsetMinutes'] as num).toInt(),
      ratePerHourPaise: (json['ratePerHourPaise'] as num?)?.toInt() ?? 0,
      effectiveRatePerHourPaise:
          (json['effectiveRatePerHourPaise'] as num?)?.toInt() ?? 0,
      effectiveSlotPricePaise:
          (json['effectiveSlotPricePaise'] as num?)?.toInt() ?? 0,
      resourceFactor: (json['resourceFactor'] as num?)?.toInt() ?? 1,
      isPeak: json['isPeak'] as bool? ?? false,
    );

Map<String, dynamic> _$PackageSlotRateToJson(_PackageSlotRate instance) =>
    <String, dynamic>{
      'offsetMinutes': instance.offsetMinutes,
      'ratePerHourPaise': instance.ratePerHourPaise,
      'effectiveRatePerHourPaise': instance.effectiveRatePerHourPaise,
      'effectiveSlotPricePaise': instance.effectiveSlotPricePaise,
      'resourceFactor': instance.resourceFactor,
      'isPeak': instance.isPeak,
    };

_PackageAvailability _$PackageAvailabilityFromJson(Map<String, dynamic> json) =>
    _PackageAvailability(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      isWholeVenue: json['isWholeVenue'] as bool? ?? false,
      resourceIds:
          (json['resourceIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      slotStatuses:
          (json['slotStatuses'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      slotRates:
          (json['slotRates'] as List<dynamic>?)
              ?.map((e) => PackageSlotRate.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$PackageAvailabilityToJson(
  _PackageAvailability instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'isWholeVenue': instance.isWholeVenue,
  'resourceIds': instance.resourceIds,
  'slotStatuses': instance.slotStatuses,
  'slotRates': instance.slotRates,
};

_VenueAvailability _$VenueAvailabilityFromJson(
  Map<String, dynamic> json,
) => _VenueAvailability(
  venueId: json['venueId'] as String,
  venueTimezone: json['venueTimezone'] as String? ?? 'Asia/Kolkata',
  businessDate: json['businessDate'] as String,
  isClosed: json['isClosed'] as bool? ?? false,
  bookableDates:
      (json['bookableDates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  slotsMeta:
      (json['slotsMeta'] as List<dynamic>?)
          ?.map((e) => AvailabilitySlotMeta.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  packages:
      (json['packages'] as List<dynamic>?)
          ?.map((e) => PackageAvailability.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$VenueAvailabilityToJson(_VenueAvailability instance) =>
    <String, dynamic>{
      'venueId': instance.venueId,
      'venueTimezone': instance.venueTimezone,
      'businessDate': instance.businessDate,
      'isClosed': instance.isClosed,
      'bookableDates': instance.bookableDates,
      'slotsMeta': instance.slotsMeta,
      'packages': instance.packages,
    };
