// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LegalLinks _$LegalLinksFromJson(Map<String, dynamic> json) => _LegalLinks(
  privacyPolicyUrl: json['privacyPolicyUrl'] as String? ?? '',
  termsUrl: json['termsUrl'] as String? ?? '',
  accountDeletionUrl: json['accountDeletionUrl'] as String? ?? '',
);

Map<String, dynamic> _$LegalLinksToJson(_LegalLinks instance) =>
    <String, dynamic>{
      'privacyPolicyUrl': instance.privacyPolicyUrl,
      'termsUrl': instance.termsUrl,
      'accountDeletionUrl': instance.accountDeletionUrl,
    };

_DiscoveryConfig _$DiscoveryConfigFromJson(Map<String, dynamic> json) =>
    _DiscoveryConfig(
      enabledFilters:
          (json['enabledFilters'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [
            'price',
            'date',
            'availability',
            'distance',
            'rating',
            'amenities',
            'sports',
            'operatingHours',
          ],
      defaultSort: json['defaultSort'] as String? ?? 'rating_desc',
    );

Map<String, dynamic> _$DiscoveryConfigToJson(_DiscoveryConfig instance) =>
    <String, dynamic>{
      'enabledFilters': instance.enabledFilters,
      'defaultSort': instance.defaultSort,
    };

_PaymentConfig _$PaymentConfigFromJson(Map<String, dynamic> json) =>
    _PaymentConfig(
      provider: json['provider'] as String? ?? 'CASHFREE',
      cashfreeMockMode: json['cashfreeMockMode'] as bool? ?? false,
    );

Map<String, dynamic> _$PaymentConfigToJson(_PaymentConfig instance) =>
    <String, dynamic>{
      'provider': instance.provider,
      'cashfreeMockMode': instance.cashfreeMockMode,
    };

_AuthConfig _$AuthConfigFromJson(Map<String, dynamic> json) => _AuthConfig(
  googleEnabled: json['googleEnabled'] as bool? ?? false,
  googleWebClientId: json['googleWebClientId'] as String? ?? '',
);

Map<String, dynamic> _$AuthConfigToJson(_AuthConfig instance) =>
    <String, dynamic>{
      'googleEnabled': instance.googleEnabled,
      'googleWebClientId': instance.googleWebClientId,
    };

_PlatformConfig _$PlatformConfigFromJson(Map<String, dynamic> json) =>
    _PlatformConfig(
      brandName: json['brandName'] as String? ?? 'Bookyourplace',
      shortName: json['shortName'] as String? ?? 'BYT',
      supportPhone: json['supportPhone'] as String? ?? '',
      defaultTimezone: json['defaultTimezone'] as String? ?? 'Asia/Kolkata',
      mvpSport: json['mvpSport'] as String? ?? 'cricket',
      legal: json['legal'] == null
          ? const LegalLinks()
          : LegalLinks.fromJson(json['legal'] as Map<String, dynamic>),
      discovery: json['discovery'] == null
          ? const DiscoveryConfig()
          : DiscoveryConfig.fromJson(json['discovery'] as Map<String, dynamic>),
      payments: json['payments'] == null
          ? const PaymentConfig()
          : PaymentConfig.fromJson(json['payments'] as Map<String, dynamic>),
      auth: json['auth'] == null
          ? const AuthConfig()
          : AuthConfig.fromJson(json['auth'] as Map<String, dynamic>),
      minSupportedAndroidVersion:
          json['minSupportedAndroidVersion'] as String? ?? '1.0.0',
    );

Map<String, dynamic> _$PlatformConfigToJson(_PlatformConfig instance) =>
    <String, dynamic>{
      'brandName': instance.brandName,
      'shortName': instance.shortName,
      'supportPhone': instance.supportPhone,
      'defaultTimezone': instance.defaultTimezone,
      'mvpSport': instance.mvpSport,
      'legal': instance.legal,
      'discovery': instance.discovery,
      'payments': instance.payments,
      'auth': instance.auth,
      'minSupportedAndroidVersion': instance.minSupportedAndroidVersion,
    };
