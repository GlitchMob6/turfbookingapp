import 'package:freezed_annotation/freezed_annotation.dart';

part 'venue_models.freezed.dart';
part 'venue_models.g.dart';

@freezed
abstract class QuickSlotItem with _$QuickSlotItem {
  const factory QuickSlotItem({
    required String venueId,
    required String venueSlug,
    required String packageId,
    @Default('') String packageName,
    required String businessDate,
    required String startAtIso,
    required String endAtIso,
    @Default(0) int ratePerHourPaise,
    @Default(false) bool isPeak,
    @Default('Asia/Kolkata') String timezone,
  }) = _QuickSlotItem;

  factory QuickSlotItem.fromJson(Map<String, dynamic> json) =>
      _$QuickSlotItemFromJson(json);
}

@freezed
abstract class VenueSummary with _$VenueSummary {
  const factory VenueSummary({
    required String id,
    required String slug,
    required String name,
    @Default('') String description,
    @Default('') String city,
    @Default('') String locality,
    @Default('') String address,
    @Default('Asia/Kolkata') String timezone,
    @Default([]) List<String> photos,
    @Default([]) List<String> amenities,
    @Default([]) List<String> sports,
    @Default(0) double ratingAvg,
    @Default(0) int ratingCount,
    int? startingPricePaise,
    @Default('OPTIONAL') String reservationFeeMode,
    @Default(15) int approvalDeadlineMinutes,
    @Default(0) int openCountToday,
    @Default([]) List<QuickSlotItem> quickSlots,
    double? distanceKm,
  }) = _VenueSummary;

  factory VenueSummary.fromJson(Map<String, dynamic> json) =>
      _$VenueSummaryFromJson(json);
}

@freezed
abstract class VenueResource with _$VenueResource {
  const factory VenueResource({
    required String id,
    required String code,
    required String name,
    @Default('GROUND') String resourceType,
    @Default('') String surfaceType,
    @Default('') String dimensions,
  }) = _VenueResource;

  factory VenueResource.fromJson(Map<String, dynamic> json) =>
      _$VenueResourceFromJson(json);
}

@freezed
abstract class VenuePackage with _$VenuePackage {
  const factory VenuePackage({
    required String id,
    required String code,
    required String name,
    @Default('') String description,
    @Default(false) bool isWholeVenue,
    @Default(1.0) double bundleMultiplier,
    @Default([]) List<String> resourceIds,
  }) = _VenuePackage;

  factory VenuePackage.fromJson(Map<String, dynamic> json) =>
      _$VenuePackageFromJson(json);
}

@freezed
abstract class CancelTier with _$CancelTier {
  const factory CancelTier({
    required int minHoursBefore,
    required int refundPercent,
  }) = _CancelTier;

  factory CancelTier.fromJson(Map<String, dynamic> json) =>
      _$CancelTierFromJson(json);
}

@freezed
abstract class VenuePolicies with _$VenuePolicies {
  const factory VenuePolicies({
    @Default(7) int advanceBookingDays,
    @Default(60) int slotStepMinutes,
    @Default(60) int minBookingMinutes,
    @Default(360) int maxBookingMinutes,
    @Default(15) int lateArrivalGraceMinutes,
    @Default(15) int approvalDeadlineMinutes,
    @Default('OPTIONAL') String reservationFeeMode,
    @Default([]) List<CancelTier> cancelPolicy,
  }) = _VenuePolicies;

  factory VenuePolicies.fromJson(Map<String, dynamic> json) =>
      _$VenuePoliciesFromJson(json);
}

@freezed
abstract class VerifiedReview with _$VerifiedReview {
  const factory VerifiedReview({
    required String id,
    required int rating,
    @Default('') String comment,
    required DateTime createdAt,
  }) = _VerifiedReview;

  factory VerifiedReview.fromJson(Map<String, dynamic> json) =>
      _$VerifiedReviewFromJson(json);
}

@freezed
abstract class VenueDetailPayload with _$VenueDetailPayload {
  const factory VenueDetailPayload({
    required String id,
    required String slug,
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('') String city,
    @Default('') String locality,
    String? googleMapsUrl,
    double? lat,
    double? lng,
    @Default('Asia/Kolkata') String timezone,
    @Default('') String supportPhone,
    @Default([]) List<String> photos,
    @Default([]) List<String> amenities,
    @Default(0) double ratingAvg,
    @Default(0) int ratingCount,
    @Default(VenuePolicies()) VenuePolicies policies,
    @Default([]) List<VenueResource> resources,
    @Default([]) List<VenuePackage> packages,
    @Default([]) List<VerifiedReview> recentReviews,
  }) = _VenueDetailPayload;

  factory VenueDetailPayload.fromJson(Map<String, dynamic> json) =>
      _$VenueDetailPayloadFromJson(json);
}

@freezed
abstract class AvailabilitySlotMeta with _$AvailabilitySlotMeta {
  const factory AvailabilitySlotMeta({
    required int offsetMinutes,
    required String startAtIso,
    required String endAtIso,
    required bool isPast,
  }) = _AvailabilitySlotMeta;

  factory AvailabilitySlotMeta.fromJson(Map<String, dynamic> json) =>
      _$AvailabilitySlotMetaFromJson(json);
}

@freezed
abstract class PackageSlotRate with _$PackageSlotRate {
  const factory PackageSlotRate({
    required int offsetMinutes,
    @Default(0) int ratePerHourPaise,
    @Default(0) int effectiveRatePerHourPaise,
    @Default(0) int effectiveSlotPricePaise,
    @Default(1) int resourceFactor,
    @Default(false) bool isPeak,
  }) = _PackageSlotRate;

  factory PackageSlotRate.fromJson(Map<String, dynamic> json) =>
      _$PackageSlotRateFromJson(json);
}

@freezed
abstract class PackageAvailability with _$PackageAvailability {
  const factory PackageAvailability({
    required String id,
    required String code,
    required String name,
    @Default(false) bool isWholeVenue,
    @Default([]) List<String> resourceIds,
    @Default([]) List<String> slotStatuses,
    @Default([]) List<PackageSlotRate> slotRates,
  }) = _PackageAvailability;

  factory PackageAvailability.fromJson(Map<String, dynamic> json) =>
      _$PackageAvailabilityFromJson(json);
}

@freezed
abstract class VenueAvailability with _$VenueAvailability {
  const factory VenueAvailability({
    required String venueId,
    @Default('Asia/Kolkata') String venueTimezone,
    required String businessDate,
    @Default(false) bool isClosed,
    @Default([]) List<String> bookableDates,
    @Default([]) List<AvailabilitySlotMeta> slotsMeta,
    @Default([]) List<PackageAvailability> packages,
  }) = _VenueAvailability;

  factory VenueAvailability.fromJson(Map<String, dynamic> json) =>
      _$VenueAvailabilityFromJson(json);
}
