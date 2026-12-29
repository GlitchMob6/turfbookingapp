// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffAssignedVenue _$StaffAssignedVenueFromJson(Map<String, dynamic> json) =>
    _StaffAssignedVenue(
      venueId: json['venueId'] as String,
      venueName: json['venueName'] as String,
      venueTimezone: json['venueTimezone'] as String? ?? 'Asia/Kolkata',
      permissions:
          (json['permissions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$StaffAssignedVenueToJson(_StaffAssignedVenue instance) =>
    <String, dynamic>{
      'venueId': instance.venueId,
      'venueName': instance.venueName,
      'venueTimezone': instance.venueTimezone,
      'permissions': instance.permissions,
    };

_AuthUser _$AuthUserFromJson(Map<String, dynamic> json) => _AuthUser(
  id: json['id'] as String,
  role: json['role'] as String,
  phoneE164: json['phoneE164'] as String?,
  username: json['username'] as String?,
  email: json['email'] as String?,
  avatarUrl: json['avatarUrl'] as String?,
  name: json['name'] as String?,
  needsUsername: json['needsUsername'] as bool? ?? false,
  needsPhone: json['needsPhone'] as bool? ?? false,
  warningCount: (json['warningCount'] as num?)?.toInt() ?? 0,
  freeBookingRestricted: json['freeBookingRestricted'] as bool? ?? false,
  assignedVenues:
      (json['assignedVenues'] as List<dynamic>?)
          ?.map((e) => StaffAssignedVenue.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$AuthUserToJson(_AuthUser instance) => <String, dynamic>{
  'id': instance.id,
  'role': instance.role,
  'phoneE164': instance.phoneE164,
  'username': instance.username,
  'email': instance.email,
  'avatarUrl': instance.avatarUrl,
  'name': instance.name,
  'needsUsername': instance.needsUsername,
  'needsPhone': instance.needsPhone,
  'warningCount': instance.warningCount,
  'freeBookingRestricted': instance.freeBookingRestricted,
  'assignedVenues': instance.assignedVenues,
};
