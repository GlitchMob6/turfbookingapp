// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaffAssignedVenue {

 String get venueId; String get venueName; String get venueTimezone; List<String> get permissions;
/// Create a copy of StaffAssignedVenue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffAssignedVenueCopyWith<StaffAssignedVenue> get copyWith => _$StaffAssignedVenueCopyWithImpl<StaffAssignedVenue>(this as StaffAssignedVenue, _$identity);

  /// Serializes this StaffAssignedVenue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffAssignedVenue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffAssignedVenue&&(identical(other.venueId, _this.venueId) || other.venueId == _this.venueId)&&(identical(other.venueName, _this.venueName) || other.venueName == _this.venueName)&&(identical(other.venueTimezone, _this.venueTimezone) || other.venueTimezone == _this.venueTimezone)&&const DeepCollectionEquality().equals(other.permissions, _this.permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffAssignedVenue;
  return Object.hash(runtimeType,_this.venueId,_this.venueName,_this.venueTimezone,const DeepCollectionEquality().hash(_this.permissions));
}

@override
String toString() {
  final _this = this as StaffAssignedVenue;
  return 'StaffAssignedVenue(venueId: ${_this.venueId}, venueName: ${_this.venueName}, venueTimezone: ${_this.venueTimezone}, permissions: ${_this.permissions})';
}


}

/// @nodoc
abstract mixin class $StaffAssignedVenueCopyWith<$Res>  {
  factory $StaffAssignedVenueCopyWith(StaffAssignedVenue value, $Res Function(StaffAssignedVenue) _then) = _$StaffAssignedVenueCopyWithImpl;
@useResult
$Res call({
 String venueId, String venueName, String venueTimezone, List<String> permissions
});




}
/// @nodoc
class _$StaffAssignedVenueCopyWithImpl<$Res>
    implements $StaffAssignedVenueCopyWith<$Res> {
  _$StaffAssignedVenueCopyWithImpl(this._self, this._then);

  final StaffAssignedVenue _self;
  final $Res Function(StaffAssignedVenue) _then;

/// Create a copy of StaffAssignedVenue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? venueId = null,Object? venueName = null,Object? venueTimezone = null,Object? permissions = null,}) {
  return _then(StaffAssignedVenue(
venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,venueName: null == venueName ? _self.venueName : venueName // ignore: cast_nullable_to_non_nullable
as String,venueTimezone: null == venueTimezone ? _self.venueTimezone : venueTimezone // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffAssignedVenue].
extension StaffAssignedVenuePatterns on StaffAssignedVenue {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffAssignedVenue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffAssignedVenue() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffAssignedVenue value)  $default,){
final _that = this;
switch (_that) {
case _StaffAssignedVenue():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffAssignedVenue value)?  $default,){
final _that = this;
switch (_that) {
case _StaffAssignedVenue() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String venueId,  String venueName,  String venueTimezone,  List<String> permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffAssignedVenue() when $default != null:
return $default(_that.venueId,_that.venueName,_that.venueTimezone,_that.permissions);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String venueId,  String venueName,  String venueTimezone,  List<String> permissions)  $default,) {final _that = this;
switch (_that) {
case _StaffAssignedVenue():
return $default(_that.venueId,_that.venueName,_that.venueTimezone,_that.permissions);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String venueId,  String venueName,  String venueTimezone,  List<String> permissions)?  $default,) {final _that = this;
switch (_that) {
case _StaffAssignedVenue() when $default != null:
return $default(_that.venueId,_that.venueName,_that.venueTimezone,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffAssignedVenue implements StaffAssignedVenue {
  const _StaffAssignedVenue({required this.venueId, required this.venueName, this.venueTimezone = 'Asia/Kolkata',  List<String> permissions = const []}): _permissions = permissions;
  factory _StaffAssignedVenue.fromJson(Map<String, dynamic> json) => _$StaffAssignedVenueFromJson(json);

@override final  String venueId;
@override final  String venueName;
@override@JsonKey() final  String venueTimezone;
 final  List<String> _permissions;
@override@JsonKey() List<String> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}


/// Create a copy of StaffAssignedVenue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffAssignedVenueCopyWith<_StaffAssignedVenue> get copyWith => __$StaffAssignedVenueCopyWithImpl<_StaffAssignedVenue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffAssignedVenueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffAssignedVenue&&(identical(other.venueId, venueId) || other.venueId == venueId)&&(identical(other.venueName, venueName) || other.venueName == venueName)&&(identical(other.venueTimezone, venueTimezone) || other.venueTimezone == venueTimezone)&&const DeepCollectionEquality().equals(other.permissions, _permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,venueId,venueName,venueTimezone,const DeepCollectionEquality().hash(_permissions));
}

@override
String toString() {
    return 'StaffAssignedVenue(venueId: $venueId, venueName: $venueName, venueTimezone: $venueTimezone, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$StaffAssignedVenueCopyWith<$Res> implements $StaffAssignedVenueCopyWith<$Res> {
  factory _$StaffAssignedVenueCopyWith(_StaffAssignedVenue value, $Res Function(_StaffAssignedVenue) _then) = __$StaffAssignedVenueCopyWithImpl;
@override @useResult
$Res call({
 String venueId, String venueName, String venueTimezone, List<String> permissions
});




}
/// @nodoc
class __$StaffAssignedVenueCopyWithImpl<$Res>
    implements _$StaffAssignedVenueCopyWith<$Res> {
  __$StaffAssignedVenueCopyWithImpl(this._self, this._then);

  final _StaffAssignedVenue _self;
  final $Res Function(_StaffAssignedVenue) _then;

/// Create a copy of StaffAssignedVenue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? venueId = null,Object? venueName = null,Object? venueTimezone = null,Object? permissions = null,}) {
  return _then(_StaffAssignedVenue(
venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,venueName: null == venueName ? _self.venueName : venueName // ignore: cast_nullable_to_non_nullable
as String,venueTimezone: null == venueTimezone ? _self.venueTimezone : venueTimezone // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$AuthUser {

 String get id; String get role; String? get phoneE164; String? get username; String? get email; String? get avatarUrl; String? get name; bool get needsUsername; bool get needsPhone; int get warningCount; bool get freeBookingRestricted; List<StaffAssignedVenue> get assignedVenues;
/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthUserCopyWith<AuthUser> get copyWith => _$AuthUserCopyWithImpl<AuthUser>(this as AuthUser, _$identity);

  /// Serializes this AuthUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.phoneE164, _this.phoneE164) || other.phoneE164 == _this.phoneE164)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.needsUsername, _this.needsUsername) || other.needsUsername == _this.needsUsername)&&(identical(other.needsPhone, _this.needsPhone) || other.needsPhone == _this.needsPhone)&&(identical(other.warningCount, _this.warningCount) || other.warningCount == _this.warningCount)&&(identical(other.freeBookingRestricted, _this.freeBookingRestricted) || other.freeBookingRestricted == _this.freeBookingRestricted)&&const DeepCollectionEquality().equals(other.assignedVenues, _this.assignedVenues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthUser;
  return Object.hash(runtimeType,_this.id,_this.role,_this.phoneE164,_this.username,_this.email,_this.avatarUrl,_this.name,_this.needsUsername,_this.needsPhone,_this.warningCount,_this.freeBookingRestricted,const DeepCollectionEquality().hash(_this.assignedVenues));
}

@override
String toString() {
  final _this = this as AuthUser;
  return 'AuthUser(id: ${_this.id}, role: ${_this.role}, phoneE164: ${_this.phoneE164}, username: ${_this.username}, email: ${_this.email}, avatarUrl: ${_this.avatarUrl}, name: ${_this.name}, needsUsername: ${_this.needsUsername}, needsPhone: ${_this.needsPhone}, warningCount: ${_this.warningCount}, freeBookingRestricted: ${_this.freeBookingRestricted}, assignedVenues: ${_this.assignedVenues})';
}


}

/// @nodoc
abstract mixin class $AuthUserCopyWith<$Res>  {
  factory $AuthUserCopyWith(AuthUser value, $Res Function(AuthUser) _then) = _$AuthUserCopyWithImpl;
@useResult
$Res call({
 String id, String role, String? phoneE164, String? username, String? email, String? avatarUrl, String? name, bool needsUsername, bool needsPhone, int warningCount, bool freeBookingRestricted, List<StaffAssignedVenue> assignedVenues
});




}
/// @nodoc
class _$AuthUserCopyWithImpl<$Res>
    implements $AuthUserCopyWith<$Res> {
  _$AuthUserCopyWithImpl(this._self, this._then);

  final AuthUser _self;
  final $Res Function(AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? role = null,Object? phoneE164 = freezed,Object? username = freezed,Object? email = freezed,Object? avatarUrl = freezed,Object? name = freezed,Object? needsUsername = null,Object? needsPhone = null,Object? warningCount = null,Object? freeBookingRestricted = null,Object? assignedVenues = null,}) {
  return _then(AuthUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,phoneE164: freezed == phoneE164 ? _self.phoneE164 : phoneE164 // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,needsUsername: null == needsUsername ? _self.needsUsername : needsUsername // ignore: cast_nullable_to_non_nullable
as bool,needsPhone: null == needsPhone ? _self.needsPhone : needsPhone // ignore: cast_nullable_to_non_nullable
as bool,warningCount: null == warningCount ? _self.warningCount : warningCount // ignore: cast_nullable_to_non_nullable
as int,freeBookingRestricted: null == freeBookingRestricted ? _self.freeBookingRestricted : freeBookingRestricted // ignore: cast_nullable_to_non_nullable
as bool,assignedVenues: null == assignedVenues ? _self.assignedVenues : assignedVenues // ignore: cast_nullable_to_non_nullable
as List<StaffAssignedVenue>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthUser].
extension AuthUserPatterns on AuthUser {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthUser value)  $default,){
final _that = this;
switch (_that) {
case _AuthUser():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthUser value)?  $default,){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String role,  String? phoneE164,  String? username,  String? email,  String? avatarUrl,  String? name,  bool needsUsername,  bool needsPhone,  int warningCount,  bool freeBookingRestricted,  List<StaffAssignedVenue> assignedVenues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.id,_that.role,_that.phoneE164,_that.username,_that.email,_that.avatarUrl,_that.name,_that.needsUsername,_that.needsPhone,_that.warningCount,_that.freeBookingRestricted,_that.assignedVenues);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String role,  String? phoneE164,  String? username,  String? email,  String? avatarUrl,  String? name,  bool needsUsername,  bool needsPhone,  int warningCount,  bool freeBookingRestricted,  List<StaffAssignedVenue> assignedVenues)  $default,) {final _that = this;
switch (_that) {
case _AuthUser():
return $default(_that.id,_that.role,_that.phoneE164,_that.username,_that.email,_that.avatarUrl,_that.name,_that.needsUsername,_that.needsPhone,_that.warningCount,_that.freeBookingRestricted,_that.assignedVenues);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String role,  String? phoneE164,  String? username,  String? email,  String? avatarUrl,  String? name,  bool needsUsername,  bool needsPhone,  int warningCount,  bool freeBookingRestricted,  List<StaffAssignedVenue> assignedVenues)?  $default,) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.id,_that.role,_that.phoneE164,_that.username,_that.email,_that.avatarUrl,_that.name,_that.needsUsername,_that.needsPhone,_that.warningCount,_that.freeBookingRestricted,_that.assignedVenues);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthUser implements AuthUser {
  const _AuthUser({required this.id, required this.role, this.phoneE164, this.username, this.email, this.avatarUrl, this.name, this.needsUsername = false, this.needsPhone = false, this.warningCount = 0, this.freeBookingRestricted = false,  List<StaffAssignedVenue> assignedVenues = const []}): _assignedVenues = assignedVenues;
  factory _AuthUser.fromJson(Map<String, dynamic> json) => _$AuthUserFromJson(json);

@override final  String id;
@override final  String role;
@override final  String? phoneE164;
@override final  String? username;
@override final  String? email;
@override final  String? avatarUrl;
@override final  String? name;
@override@JsonKey() final  bool needsUsername;
@override@JsonKey() final  bool needsPhone;
@override@JsonKey() final  int warningCount;
@override@JsonKey() final  bool freeBookingRestricted;
 final  List<StaffAssignedVenue> _assignedVenues;
@override@JsonKey() List<StaffAssignedVenue> get assignedVenues {
  if (_assignedVenues is EqualUnmodifiableListView) return _assignedVenues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assignedVenues);
}


/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthUserCopyWith<_AuthUser> get copyWith => __$AuthUserCopyWithImpl<_AuthUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthUserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthUser&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.phoneE164, phoneE164) || other.phoneE164 == phoneE164)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.name, name) || other.name == name)&&(identical(other.needsUsername, needsUsername) || other.needsUsername == needsUsername)&&(identical(other.needsPhone, needsPhone) || other.needsPhone == needsPhone)&&(identical(other.warningCount, warningCount) || other.warningCount == warningCount)&&(identical(other.freeBookingRestricted, freeBookingRestricted) || other.freeBookingRestricted == freeBookingRestricted)&&const DeepCollectionEquality().equals(other.assignedVenues, _assignedVenues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,role,phoneE164,username,email,avatarUrl,name,needsUsername,needsPhone,warningCount,freeBookingRestricted,const DeepCollectionEquality().hash(_assignedVenues));
}

@override
String toString() {
    return 'AuthUser(id: $id, role: $role, phoneE164: $phoneE164, username: $username, email: $email, avatarUrl: $avatarUrl, name: $name, needsUsername: $needsUsername, needsPhone: $needsPhone, warningCount: $warningCount, freeBookingRestricted: $freeBookingRestricted, assignedVenues: $assignedVenues)';
}


}

/// @nodoc
abstract mixin class _$AuthUserCopyWith<$Res> implements $AuthUserCopyWith<$Res> {
  factory _$AuthUserCopyWith(_AuthUser value, $Res Function(_AuthUser) _then) = __$AuthUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String role, String? phoneE164, String? username, String? email, String? avatarUrl, String? name, bool needsUsername, bool needsPhone, int warningCount, bool freeBookingRestricted, List<StaffAssignedVenue> assignedVenues
});




}
/// @nodoc
class __$AuthUserCopyWithImpl<$Res>
    implements _$AuthUserCopyWith<$Res> {
  __$AuthUserCopyWithImpl(this._self, this._then);

  final _AuthUser _self;
  final $Res Function(_AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? role = null,Object? phoneE164 = freezed,Object? username = freezed,Object? email = freezed,Object? avatarUrl = freezed,Object? name = freezed,Object? needsUsername = null,Object? needsPhone = null,Object? warningCount = null,Object? freeBookingRestricted = null,Object? assignedVenues = null,}) {
  return _then(_AuthUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,phoneE164: freezed == phoneE164 ? _self.phoneE164 : phoneE164 // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,needsUsername: null == needsUsername ? _self.needsUsername : needsUsername // ignore: cast_nullable_to_non_nullable
as bool,needsPhone: null == needsPhone ? _self.needsPhone : needsPhone // ignore: cast_nullable_to_non_nullable
as bool,warningCount: null == warningCount ? _self.warningCount : warningCount // ignore: cast_nullable_to_non_nullable
as int,freeBookingRestricted: null == freeBookingRestricted ? _self.freeBookingRestricted : freeBookingRestricted // ignore: cast_nullable_to_non_nullable
as bool,assignedVenues: null == assignedVenues ? _self._assignedVenues : assignedVenues // ignore: cast_nullable_to_non_nullable
as List<StaffAssignedVenue>,
  ));
}


}

/// @nodoc
mixin _$AuthState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthState()';
}


}

/// @nodoc
class $AuthStateCopyWith<$Res>  {
$AuthStateCopyWith(AuthState _, $Res Function(AuthState) __);
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AuthHydrating value)?  hydrating,TResult Function( AuthGuest value)?  guest,TResult Function( AuthAuthenticated value)?  authenticated,TResult Function( AuthWebPortalOnly value)?  webPortalOnly,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AuthHydrating() when hydrating != null:
return hydrating(_that);case AuthGuest() when guest != null:
return guest(_that);case AuthAuthenticated() when authenticated != null:
return authenticated(_that);case AuthWebPortalOnly() when webPortalOnly != null:
return webPortalOnly(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AuthHydrating value)  hydrating,required TResult Function( AuthGuest value)  guest,required TResult Function( AuthAuthenticated value)  authenticated,required TResult Function( AuthWebPortalOnly value)  webPortalOnly,}){
final _that = this;
switch (_that) {
case AuthHydrating():
return hydrating(_that);case AuthGuest():
return guest(_that);case AuthAuthenticated():
return authenticated(_that);case AuthWebPortalOnly():
return webPortalOnly(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AuthHydrating value)?  hydrating,TResult? Function( AuthGuest value)?  guest,TResult? Function( AuthAuthenticated value)?  authenticated,TResult? Function( AuthWebPortalOnly value)?  webPortalOnly,}){
final _that = this;
switch (_that) {
case AuthHydrating() when hydrating != null:
return hydrating(_that);case AuthGuest() when guest != null:
return guest(_that);case AuthAuthenticated() when authenticated != null:
return authenticated(_that);case AuthWebPortalOnly() when webPortalOnly != null:
return webPortalOnly(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  hydrating,TResult Function()?  guest,TResult Function( AuthUser user)?  authenticated,TResult Function()?  webPortalOnly,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AuthHydrating() when hydrating != null:
return hydrating();case AuthGuest() when guest != null:
return guest();case AuthAuthenticated() when authenticated != null:
return authenticated(_that.user);case AuthWebPortalOnly() when webPortalOnly != null:
return webPortalOnly();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  hydrating,required TResult Function()  guest,required TResult Function( AuthUser user)  authenticated,required TResult Function()  webPortalOnly,}) {final _that = this;
switch (_that) {
case AuthHydrating():
return hydrating();case AuthGuest():
return guest();case AuthAuthenticated():
return authenticated(_that.user);case AuthWebPortalOnly():
return webPortalOnly();}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  hydrating,TResult? Function()?  guest,TResult? Function( AuthUser user)?  authenticated,TResult? Function()?  webPortalOnly,}) {final _that = this;
switch (_that) {
case AuthHydrating() when hydrating != null:
return hydrating();case AuthGuest() when guest != null:
return guest();case AuthAuthenticated() when authenticated != null:
return authenticated(_that.user);case AuthWebPortalOnly() when webPortalOnly != null:
return webPortalOnly();case _:
  return null;

}
}

}

/// @nodoc


class AuthHydrating implements AuthState {
  const AuthHydrating();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthHydrating);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthState.hydrating()';
}


}




/// @nodoc


class AuthGuest implements AuthState {
  const AuthGuest();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthGuest);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthState.guest()';
}


}




/// @nodoc


class AuthAuthenticated implements AuthState {
  const AuthAuthenticated(this.user);
  

 final  AuthUser user;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthAuthenticatedCopyWith<AuthAuthenticated> get copyWith => _$AuthAuthenticatedCopyWithImpl<AuthAuthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthAuthenticated&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user);
}

@override
String toString() {
    return 'AuthState.authenticated(user: $user)';
}


}

/// @nodoc
abstract mixin class $AuthAuthenticatedCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory $AuthAuthenticatedCopyWith(AuthAuthenticated value, $Res Function(AuthAuthenticated) _then) = _$AuthAuthenticatedCopyWithImpl;
@useResult
$Res call({
 AuthUser user
});


$AuthUserCopyWith<$Res> get user;

}
/// @nodoc
class _$AuthAuthenticatedCopyWithImpl<$Res>
    implements $AuthAuthenticatedCopyWith<$Res> {
  _$AuthAuthenticatedCopyWithImpl(this._self, this._then);

  final AuthAuthenticated _self;
  final $Res Function(AuthAuthenticated) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(AuthAuthenticated(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUser,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserCopyWith<$Res> get user {
  
  return $AuthUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc


class AuthWebPortalOnly implements AuthState {
  const AuthWebPortalOnly();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthWebPortalOnly);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthState.webPortalOnly()';
}


}




// dart format on
