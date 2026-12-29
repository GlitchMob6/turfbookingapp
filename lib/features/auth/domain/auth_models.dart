import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

@freezed
abstract class StaffAssignedVenue with _$StaffAssignedVenue {
  const factory StaffAssignedVenue({
    required String venueId,
    required String venueName,
    @Default('Asia/Kolkata') String venueTimezone,
    @Default([]) List<String> permissions,
  }) = _StaffAssignedVenue;

  factory StaffAssignedVenue.fromJson(Map<String, dynamic> json) =>
      _$StaffAssignedVenueFromJson(json);
}

@freezed
abstract class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String id,
    required String role, // 'CUSTOMER' | 'STAFF'
    String? phoneE164,
    String? username,
    String? email,
    String? avatarUrl,
    String? name,
    @Default(false) bool needsUsername,
    @Default(false) bool needsPhone,
    @Default(0) int warningCount,
    @Default(false) bool freeBookingRestricted,
    @Default([]) List<StaffAssignedVenue> assignedVenues,
  }) = _AuthUser;

  factory AuthUser.fromJson(Map<String, dynamic> json) =>
      _$AuthUserFromJson(json);
}

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.hydrating() = AuthHydrating;
  const factory AuthState.guest() = AuthGuest;
  const factory AuthState.authenticated(AuthUser user) = AuthAuthenticated;
  const factory AuthState.webPortalOnly() = AuthWebPortalOnly;
}
