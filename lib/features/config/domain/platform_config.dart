import 'package:freezed_annotation/freezed_annotation.dart';

part 'platform_config.freezed.dart';
part 'platform_config.g.dart';

@freezed
abstract class LegalLinks with _$LegalLinks {
  const factory LegalLinks({
    @Default('') String privacyPolicyUrl,
    @Default('') String termsUrl,
    @Default('') String accountDeletionUrl,
  }) = _LegalLinks;

  factory LegalLinks.fromJson(Map<String, dynamic> json) =>
      _$LegalLinksFromJson(json);
}

@freezed
abstract class DiscoveryConfig with _$DiscoveryConfig {
  const factory DiscoveryConfig({
    @Default([
      'price',
      'date',
      'availability',
      'distance',
      'rating',
      'amenities',
      'sports',
      'operatingHours',
    ])
    List<String> enabledFilters,
    @Default('rating_desc') String defaultSort,
  }) = _DiscoveryConfig;

  factory DiscoveryConfig.fromJson(Map<String, dynamic> json) =>
      _$DiscoveryConfigFromJson(json);
}

@freezed
abstract class PaymentConfig with _$PaymentConfig {
  const factory PaymentConfig({
    @Default('CASHFREE') String provider,
    @Default(false) bool cashfreeMockMode,
  }) = _PaymentConfig;

  factory PaymentConfig.fromJson(Map<String, dynamic> json) =>
      _$PaymentConfigFromJson(json);
}

@freezed
abstract class AuthConfig with _$AuthConfig {
  const factory AuthConfig({
    @Default(false) bool googleEnabled,
    @Default('') String googleWebClientId,
  }) = _AuthConfig;

  factory AuthConfig.fromJson(Map<String, dynamic> json) =>
      _$AuthConfigFromJson(json);
}

@freezed
abstract class PlatformConfig with _$PlatformConfig {
  const factory PlatformConfig({
    @Default('Bookyourplace') String brandName,
    @Default('BYT') String shortName,
    @Default('') String supportPhone,
    @Default('Asia/Kolkata') String defaultTimezone,
    @Default('cricket') String mvpSport,
    @Default(LegalLinks()) LegalLinks legal,
    @Default(DiscoveryConfig()) DiscoveryConfig discovery,
    @Default(PaymentConfig()) PaymentConfig payments,
    @Default(AuthConfig()) AuthConfig auth,
    @Default('1.0.0') String minSupportedAndroidVersion,
  }) = _PlatformConfig;

  factory PlatformConfig.fromJson(Map<String, dynamic> json) =>
      _$PlatformConfigFromJson(json);
}
