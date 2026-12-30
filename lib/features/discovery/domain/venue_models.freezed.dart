// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'venue_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuickSlotItem {

 String get venueId; String get venueSlug; String get packageId; String get packageName; String get businessDate; String get startAtIso; String get endAtIso; int get ratePerHourPaise; bool get isPeak; String get timezone;
/// Create a copy of QuickSlotItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuickSlotItemCopyWith<QuickSlotItem> get copyWith => _$QuickSlotItemCopyWithImpl<QuickSlotItem>(this as QuickSlotItem, _$identity);

  /// Serializes this QuickSlotItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuickSlotItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuickSlotItem&&(identical(other.venueId, _this.venueId) || other.venueId == _this.venueId)&&(identical(other.venueSlug, _this.venueSlug) || other.venueSlug == _this.venueSlug)&&(identical(other.packageId, _this.packageId) || other.packageId == _this.packageId)&&(identical(other.packageName, _this.packageName) || other.packageName == _this.packageName)&&(identical(other.businessDate, _this.businessDate) || other.businessDate == _this.businessDate)&&(identical(other.startAtIso, _this.startAtIso) || other.startAtIso == _this.startAtIso)&&(identical(other.endAtIso, _this.endAtIso) || other.endAtIso == _this.endAtIso)&&(identical(other.ratePerHourPaise, _this.ratePerHourPaise) || other.ratePerHourPaise == _this.ratePerHourPaise)&&(identical(other.isPeak, _this.isPeak) || other.isPeak == _this.isPeak)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuickSlotItem;
  return Object.hash(runtimeType,_this.venueId,_this.venueSlug,_this.packageId,_this.packageName,_this.businessDate,_this.startAtIso,_this.endAtIso,_this.ratePerHourPaise,_this.isPeak,_this.timezone);
}

@override
String toString() {
  final _this = this as QuickSlotItem;
  return 'QuickSlotItem(venueId: ${_this.venueId}, venueSlug: ${_this.venueSlug}, packageId: ${_this.packageId}, packageName: ${_this.packageName}, businessDate: ${_this.businessDate}, startAtIso: ${_this.startAtIso}, endAtIso: ${_this.endAtIso}, ratePerHourPaise: ${_this.ratePerHourPaise}, isPeak: ${_this.isPeak}, timezone: ${_this.timezone})';
}


}

/// @nodoc
abstract mixin class $QuickSlotItemCopyWith<$Res>  {
  factory $QuickSlotItemCopyWith(QuickSlotItem value, $Res Function(QuickSlotItem) _then) = _$QuickSlotItemCopyWithImpl;
@useResult
$Res call({
 String venueId, String venueSlug, String packageId, String packageName, String businessDate, String startAtIso, String endAtIso, int ratePerHourPaise, bool isPeak, String timezone
});




}
/// @nodoc
class _$QuickSlotItemCopyWithImpl<$Res>
    implements $QuickSlotItemCopyWith<$Res> {
  _$QuickSlotItemCopyWithImpl(this._self, this._then);

  final QuickSlotItem _self;
  final $Res Function(QuickSlotItem) _then;

/// Create a copy of QuickSlotItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? venueId = null,Object? venueSlug = null,Object? packageId = null,Object? packageName = null,Object? businessDate = null,Object? startAtIso = null,Object? endAtIso = null,Object? ratePerHourPaise = null,Object? isPeak = null,Object? timezone = null,}) {
  return _then(QuickSlotItem(
venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,venueSlug: null == venueSlug ? _self.venueSlug : venueSlug // ignore: cast_nullable_to_non_nullable
as String,packageId: null == packageId ? _self.packageId : packageId // ignore: cast_nullable_to_non_nullable
as String,packageName: null == packageName ? _self.packageName : packageName // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,startAtIso: null == startAtIso ? _self.startAtIso : startAtIso // ignore: cast_nullable_to_non_nullable
as String,endAtIso: null == endAtIso ? _self.endAtIso : endAtIso // ignore: cast_nullable_to_non_nullable
as String,ratePerHourPaise: null == ratePerHourPaise ? _self.ratePerHourPaise : ratePerHourPaise // ignore: cast_nullable_to_non_nullable
as int,isPeak: null == isPeak ? _self.isPeak : isPeak // ignore: cast_nullable_to_non_nullable
as bool,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [QuickSlotItem].
extension QuickSlotItemPatterns on QuickSlotItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuickSlotItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuickSlotItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuickSlotItem value)  $default,){
final _that = this;
switch (_that) {
case _QuickSlotItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuickSlotItem value)?  $default,){
final _that = this;
switch (_that) {
case _QuickSlotItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String venueId,  String venueSlug,  String packageId,  String packageName,  String businessDate,  String startAtIso,  String endAtIso,  int ratePerHourPaise,  bool isPeak,  String timezone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuickSlotItem() when $default != null:
return $default(_that.venueId,_that.venueSlug,_that.packageId,_that.packageName,_that.businessDate,_that.startAtIso,_that.endAtIso,_that.ratePerHourPaise,_that.isPeak,_that.timezone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String venueId,  String venueSlug,  String packageId,  String packageName,  String businessDate,  String startAtIso,  String endAtIso,  int ratePerHourPaise,  bool isPeak,  String timezone)  $default,) {final _that = this;
switch (_that) {
case _QuickSlotItem():
return $default(_that.venueId,_that.venueSlug,_that.packageId,_that.packageName,_that.businessDate,_that.startAtIso,_that.endAtIso,_that.ratePerHourPaise,_that.isPeak,_that.timezone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String venueId,  String venueSlug,  String packageId,  String packageName,  String businessDate,  String startAtIso,  String endAtIso,  int ratePerHourPaise,  bool isPeak,  String timezone)?  $default,) {final _that = this;
switch (_that) {
case _QuickSlotItem() when $default != null:
return $default(_that.venueId,_that.venueSlug,_that.packageId,_that.packageName,_that.businessDate,_that.startAtIso,_that.endAtIso,_that.ratePerHourPaise,_that.isPeak,_that.timezone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuickSlotItem implements QuickSlotItem {
  const _QuickSlotItem({required this.venueId, required this.venueSlug, required this.packageId, this.packageName = '', required this.businessDate, required this.startAtIso, required this.endAtIso, this.ratePerHourPaise = 0, this.isPeak = false, this.timezone = 'Asia/Kolkata'});
  factory _QuickSlotItem.fromJson(Map<String, dynamic> json) => _$QuickSlotItemFromJson(json);

@override final  String venueId;
@override final  String venueSlug;
@override final  String packageId;
@override@JsonKey() final  String packageName;
@override final  String businessDate;
@override final  String startAtIso;
@override final  String endAtIso;
@override@JsonKey() final  int ratePerHourPaise;
@override@JsonKey() final  bool isPeak;
@override@JsonKey() final  String timezone;

/// Create a copy of QuickSlotItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuickSlotItemCopyWith<_QuickSlotItem> get copyWith => __$QuickSlotItemCopyWithImpl<_QuickSlotItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuickSlotItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuickSlotItem&&(identical(other.venueId, venueId) || other.venueId == venueId)&&(identical(other.venueSlug, venueSlug) || other.venueSlug == venueSlug)&&(identical(other.packageId, packageId) || other.packageId == packageId)&&(identical(other.packageName, packageName) || other.packageName == packageName)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.startAtIso, startAtIso) || other.startAtIso == startAtIso)&&(identical(other.endAtIso, endAtIso) || other.endAtIso == endAtIso)&&(identical(other.ratePerHourPaise, ratePerHourPaise) || other.ratePerHourPaise == ratePerHourPaise)&&(identical(other.isPeak, isPeak) || other.isPeak == isPeak)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,venueId,venueSlug,packageId,packageName,businessDate,startAtIso,endAtIso,ratePerHourPaise,isPeak,timezone);
}

@override
String toString() {
    return 'QuickSlotItem(venueId: $venueId, venueSlug: $venueSlug, packageId: $packageId, packageName: $packageName, businessDate: $businessDate, startAtIso: $startAtIso, endAtIso: $endAtIso, ratePerHourPaise: $ratePerHourPaise, isPeak: $isPeak, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class _$QuickSlotItemCopyWith<$Res> implements $QuickSlotItemCopyWith<$Res> {
  factory _$QuickSlotItemCopyWith(_QuickSlotItem value, $Res Function(_QuickSlotItem) _then) = __$QuickSlotItemCopyWithImpl;
@override @useResult
$Res call({
 String venueId, String venueSlug, String packageId, String packageName, String businessDate, String startAtIso, String endAtIso, int ratePerHourPaise, bool isPeak, String timezone
});




}
/// @nodoc
class __$QuickSlotItemCopyWithImpl<$Res>
    implements _$QuickSlotItemCopyWith<$Res> {
  __$QuickSlotItemCopyWithImpl(this._self, this._then);

  final _QuickSlotItem _self;
  final $Res Function(_QuickSlotItem) _then;

/// Create a copy of QuickSlotItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? venueId = null,Object? venueSlug = null,Object? packageId = null,Object? packageName = null,Object? businessDate = null,Object? startAtIso = null,Object? endAtIso = null,Object? ratePerHourPaise = null,Object? isPeak = null,Object? timezone = null,}) {
  return _then(_QuickSlotItem(
venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,venueSlug: null == venueSlug ? _self.venueSlug : venueSlug // ignore: cast_nullable_to_non_nullable
as String,packageId: null == packageId ? _self.packageId : packageId // ignore: cast_nullable_to_non_nullable
as String,packageName: null == packageName ? _self.packageName : packageName // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,startAtIso: null == startAtIso ? _self.startAtIso : startAtIso // ignore: cast_nullable_to_non_nullable
as String,endAtIso: null == endAtIso ? _self.endAtIso : endAtIso // ignore: cast_nullable_to_non_nullable
as String,ratePerHourPaise: null == ratePerHourPaise ? _self.ratePerHourPaise : ratePerHourPaise // ignore: cast_nullable_to_non_nullable
as int,isPeak: null == isPeak ? _self.isPeak : isPeak // ignore: cast_nullable_to_non_nullable
as bool,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$VenueSummary {

 String get id; String get slug; String get name; String get description; String get city; String get locality; String get address; String get timezone; List<String> get photos; List<String> get amenities; List<String> get sports; double get ratingAvg; int get ratingCount; int? get startingPricePaise; String get reservationFeeMode; int get approvalDeadlineMinutes; int get openCountToday; List<QuickSlotItem> get quickSlots; double? get distanceKm;
/// Create a copy of VenueSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VenueSummaryCopyWith<VenueSummary> get copyWith => _$VenueSummaryCopyWithImpl<VenueSummary>(this as VenueSummary, _$identity);

  /// Serializes this VenueSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VenueSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VenueSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.locality, _this.locality) || other.locality == _this.locality)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&const DeepCollectionEquality().equals(other.photos, _this.photos)&&const DeepCollectionEquality().equals(other.amenities, _this.amenities)&&const DeepCollectionEquality().equals(other.sports, _this.sports)&&(identical(other.ratingAvg, _this.ratingAvg) || other.ratingAvg == _this.ratingAvg)&&(identical(other.ratingCount, _this.ratingCount) || other.ratingCount == _this.ratingCount)&&(identical(other.startingPricePaise, _this.startingPricePaise) || other.startingPricePaise == _this.startingPricePaise)&&(identical(other.reservationFeeMode, _this.reservationFeeMode) || other.reservationFeeMode == _this.reservationFeeMode)&&(identical(other.approvalDeadlineMinutes, _this.approvalDeadlineMinutes) || other.approvalDeadlineMinutes == _this.approvalDeadlineMinutes)&&(identical(other.openCountToday, _this.openCountToday) || other.openCountToday == _this.openCountToday)&&const DeepCollectionEquality().equals(other.quickSlots, _this.quickSlots)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VenueSummary;
  return Object.hashAll([runtimeType,_this.id,_this.slug,_this.name,_this.description,_this.city,_this.locality,_this.address,_this.timezone,const DeepCollectionEquality().hash(_this.photos),const DeepCollectionEquality().hash(_this.amenities),const DeepCollectionEquality().hash(_this.sports),_this.ratingAvg,_this.ratingCount,_this.startingPricePaise,_this.reservationFeeMode,_this.approvalDeadlineMinutes,_this.openCountToday,const DeepCollectionEquality().hash(_this.quickSlots),_this.distanceKm]);
}

@override
String toString() {
  final _this = this as VenueSummary;
  return 'VenueSummary(id: ${_this.id}, slug: ${_this.slug}, name: ${_this.name}, description: ${_this.description}, city: ${_this.city}, locality: ${_this.locality}, address: ${_this.address}, timezone: ${_this.timezone}, photos: ${_this.photos}, amenities: ${_this.amenities}, sports: ${_this.sports}, ratingAvg: ${_this.ratingAvg}, ratingCount: ${_this.ratingCount}, startingPricePaise: ${_this.startingPricePaise}, reservationFeeMode: ${_this.reservationFeeMode}, approvalDeadlineMinutes: ${_this.approvalDeadlineMinutes}, openCountToday: ${_this.openCountToday}, quickSlots: ${_this.quickSlots}, distanceKm: ${_this.distanceKm})';
}


}

/// @nodoc
abstract mixin class $VenueSummaryCopyWith<$Res>  {
  factory $VenueSummaryCopyWith(VenueSummary value, $Res Function(VenueSummary) _then) = _$VenueSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String name, String description, String city, String locality, String address, String timezone, List<String> photos, List<String> amenities, List<String> sports, double ratingAvg, int ratingCount, int? startingPricePaise, String reservationFeeMode, int approvalDeadlineMinutes, int openCountToday, List<QuickSlotItem> quickSlots, double? distanceKm
});




}
/// @nodoc
class _$VenueSummaryCopyWithImpl<$Res>
    implements $VenueSummaryCopyWith<$Res> {
  _$VenueSummaryCopyWithImpl(this._self, this._then);

  final VenueSummary _self;
  final $Res Function(VenueSummary) _then;

/// Create a copy of VenueSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? description = null,Object? city = null,Object? locality = null,Object? address = null,Object? timezone = null,Object? photos = null,Object? amenities = null,Object? sports = null,Object? ratingAvg = null,Object? ratingCount = null,Object? startingPricePaise = freezed,Object? reservationFeeMode = null,Object? approvalDeadlineMinutes = null,Object? openCountToday = null,Object? quickSlots = null,Object? distanceKm = freezed,}) {
  return _then(VenueSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,locality: null == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,amenities: null == amenities ? _self.amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,sports: null == sports ? _self.sports : sports // ignore: cast_nullable_to_non_nullable
as List<String>,ratingAvg: null == ratingAvg ? _self.ratingAvg : ratingAvg // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,startingPricePaise: freezed == startingPricePaise ? _self.startingPricePaise : startingPricePaise // ignore: cast_nullable_to_non_nullable
as int?,reservationFeeMode: null == reservationFeeMode ? _self.reservationFeeMode : reservationFeeMode // ignore: cast_nullable_to_non_nullable
as String,approvalDeadlineMinutes: null == approvalDeadlineMinutes ? _self.approvalDeadlineMinutes : approvalDeadlineMinutes // ignore: cast_nullable_to_non_nullable
as int,openCountToday: null == openCountToday ? _self.openCountToday : openCountToday // ignore: cast_nullable_to_non_nullable
as int,quickSlots: null == quickSlots ? _self.quickSlots : quickSlots // ignore: cast_nullable_to_non_nullable
as List<QuickSlotItem>,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [VenueSummary].
extension VenueSummaryPatterns on VenueSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VenueSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VenueSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VenueSummary value)  $default,){
final _that = this;
switch (_that) {
case _VenueSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VenueSummary value)?  $default,){
final _that = this;
switch (_that) {
case _VenueSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String description,  String city,  String locality,  String address,  String timezone,  List<String> photos,  List<String> amenities,  List<String> sports,  double ratingAvg,  int ratingCount,  int? startingPricePaise,  String reservationFeeMode,  int approvalDeadlineMinutes,  int openCountToday,  List<QuickSlotItem> quickSlots,  double? distanceKm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VenueSummary() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.description,_that.city,_that.locality,_that.address,_that.timezone,_that.photos,_that.amenities,_that.sports,_that.ratingAvg,_that.ratingCount,_that.startingPricePaise,_that.reservationFeeMode,_that.approvalDeadlineMinutes,_that.openCountToday,_that.quickSlots,_that.distanceKm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String description,  String city,  String locality,  String address,  String timezone,  List<String> photos,  List<String> amenities,  List<String> sports,  double ratingAvg,  int ratingCount,  int? startingPricePaise,  String reservationFeeMode,  int approvalDeadlineMinutes,  int openCountToday,  List<QuickSlotItem> quickSlots,  double? distanceKm)  $default,) {final _that = this;
switch (_that) {
case _VenueSummary():
return $default(_that.id,_that.slug,_that.name,_that.description,_that.city,_that.locality,_that.address,_that.timezone,_that.photos,_that.amenities,_that.sports,_that.ratingAvg,_that.ratingCount,_that.startingPricePaise,_that.reservationFeeMode,_that.approvalDeadlineMinutes,_that.openCountToday,_that.quickSlots,_that.distanceKm);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String name,  String description,  String city,  String locality,  String address,  String timezone,  List<String> photos,  List<String> amenities,  List<String> sports,  double ratingAvg,  int ratingCount,  int? startingPricePaise,  String reservationFeeMode,  int approvalDeadlineMinutes,  int openCountToday,  List<QuickSlotItem> quickSlots,  double? distanceKm)?  $default,) {final _that = this;
switch (_that) {
case _VenueSummary() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.description,_that.city,_that.locality,_that.address,_that.timezone,_that.photos,_that.amenities,_that.sports,_that.ratingAvg,_that.ratingCount,_that.startingPricePaise,_that.reservationFeeMode,_that.approvalDeadlineMinutes,_that.openCountToday,_that.quickSlots,_that.distanceKm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VenueSummary implements VenueSummary {
  const _VenueSummary({required this.id, required this.slug, required this.name, this.description = '', this.city = '', this.locality = '', this.address = '', this.timezone = 'Asia/Kolkata',  List<String> photos = const [],  List<String> amenities = const [],  List<String> sports = const [], this.ratingAvg = 0, this.ratingCount = 0, this.startingPricePaise, this.reservationFeeMode = 'OPTIONAL', this.approvalDeadlineMinutes = 15, this.openCountToday = 0,  List<QuickSlotItem> quickSlots = const [], this.distanceKm}): _photos = photos,_amenities = amenities,_sports = sports,_quickSlots = quickSlots;
  factory _VenueSummary.fromJson(Map<String, dynamic> json) => _$VenueSummaryFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String city;
@override@JsonKey() final  String locality;
@override@JsonKey() final  String address;
@override@JsonKey() final  String timezone;
 final  List<String> _photos;
@override@JsonKey() List<String> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

 final  List<String> _amenities;
@override@JsonKey() List<String> get amenities {
  if (_amenities is EqualUnmodifiableListView) return _amenities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenities);
}

 final  List<String> _sports;
@override@JsonKey() List<String> get sports {
  if (_sports is EqualUnmodifiableListView) return _sports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sports);
}

@override@JsonKey() final  double ratingAvg;
@override@JsonKey() final  int ratingCount;
@override final  int? startingPricePaise;
@override@JsonKey() final  String reservationFeeMode;
@override@JsonKey() final  int approvalDeadlineMinutes;
@override@JsonKey() final  int openCountToday;
 final  List<QuickSlotItem> _quickSlots;
@override@JsonKey() List<QuickSlotItem> get quickSlots {
  if (_quickSlots is EqualUnmodifiableListView) return _quickSlots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quickSlots);
}

@override final  double? distanceKm;

/// Create a copy of VenueSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VenueSummaryCopyWith<_VenueSummary> get copyWith => __$VenueSummaryCopyWithImpl<_VenueSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VenueSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VenueSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.city, city) || other.city == city)&&(identical(other.locality, locality) || other.locality == locality)&&(identical(other.address, address) || other.address == address)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&const DeepCollectionEquality().equals(other.photos, _photos)&&const DeepCollectionEquality().equals(other.amenities, _amenities)&&const DeepCollectionEquality().equals(other.sports, _sports)&&(identical(other.ratingAvg, ratingAvg) || other.ratingAvg == ratingAvg)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.startingPricePaise, startingPricePaise) || other.startingPricePaise == startingPricePaise)&&(identical(other.reservationFeeMode, reservationFeeMode) || other.reservationFeeMode == reservationFeeMode)&&(identical(other.approvalDeadlineMinutes, approvalDeadlineMinutes) || other.approvalDeadlineMinutes == approvalDeadlineMinutes)&&(identical(other.openCountToday, openCountToday) || other.openCountToday == openCountToday)&&const DeepCollectionEquality().equals(other.quickSlots, _quickSlots)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,slug,name,description,city,locality,address,timezone,const DeepCollectionEquality().hash(_photos),const DeepCollectionEquality().hash(_amenities),const DeepCollectionEquality().hash(_sports),ratingAvg,ratingCount,startingPricePaise,reservationFeeMode,approvalDeadlineMinutes,openCountToday,const DeepCollectionEquality().hash(_quickSlots),distanceKm]);
}

@override
String toString() {
    return 'VenueSummary(id: $id, slug: $slug, name: $name, description: $description, city: $city, locality: $locality, address: $address, timezone: $timezone, photos: $photos, amenities: $amenities, sports: $sports, ratingAvg: $ratingAvg, ratingCount: $ratingCount, startingPricePaise: $startingPricePaise, reservationFeeMode: $reservationFeeMode, approvalDeadlineMinutes: $approvalDeadlineMinutes, openCountToday: $openCountToday, quickSlots: $quickSlots, distanceKm: $distanceKm)';
}


}

/// @nodoc
abstract mixin class _$VenueSummaryCopyWith<$Res> implements $VenueSummaryCopyWith<$Res> {
  factory _$VenueSummaryCopyWith(_VenueSummary value, $Res Function(_VenueSummary) _then) = __$VenueSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String name, String description, String city, String locality, String address, String timezone, List<String> photos, List<String> amenities, List<String> sports, double ratingAvg, int ratingCount, int? startingPricePaise, String reservationFeeMode, int approvalDeadlineMinutes, int openCountToday, List<QuickSlotItem> quickSlots, double? distanceKm
});




}
/// @nodoc
class __$VenueSummaryCopyWithImpl<$Res>
    implements _$VenueSummaryCopyWith<$Res> {
  __$VenueSummaryCopyWithImpl(this._self, this._then);

  final _VenueSummary _self;
  final $Res Function(_VenueSummary) _then;

/// Create a copy of VenueSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? description = null,Object? city = null,Object? locality = null,Object? address = null,Object? timezone = null,Object? photos = null,Object? amenities = null,Object? sports = null,Object? ratingAvg = null,Object? ratingCount = null,Object? startingPricePaise = freezed,Object? reservationFeeMode = null,Object? approvalDeadlineMinutes = null,Object? openCountToday = null,Object? quickSlots = null,Object? distanceKm = freezed,}) {
  return _then(_VenueSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,locality: null == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,sports: null == sports ? _self._sports : sports // ignore: cast_nullable_to_non_nullable
as List<String>,ratingAvg: null == ratingAvg ? _self.ratingAvg : ratingAvg // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,startingPricePaise: freezed == startingPricePaise ? _self.startingPricePaise : startingPricePaise // ignore: cast_nullable_to_non_nullable
as int?,reservationFeeMode: null == reservationFeeMode ? _self.reservationFeeMode : reservationFeeMode // ignore: cast_nullable_to_non_nullable
as String,approvalDeadlineMinutes: null == approvalDeadlineMinutes ? _self.approvalDeadlineMinutes : approvalDeadlineMinutes // ignore: cast_nullable_to_non_nullable
as int,openCountToday: null == openCountToday ? _self.openCountToday : openCountToday // ignore: cast_nullable_to_non_nullable
as int,quickSlots: null == quickSlots ? _self._quickSlots : quickSlots // ignore: cast_nullable_to_non_nullable
as List<QuickSlotItem>,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$VenueResource {

 String get id; String get code; String get name; String get resourceType; String get surfaceType; String get dimensions;
/// Create a copy of VenueResource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VenueResourceCopyWith<VenueResource> get copyWith => _$VenueResourceCopyWithImpl<VenueResource>(this as VenueResource, _$identity);

  /// Serializes this VenueResource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VenueResource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VenueResource&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.resourceType, _this.resourceType) || other.resourceType == _this.resourceType)&&(identical(other.surfaceType, _this.surfaceType) || other.surfaceType == _this.surfaceType)&&(identical(other.dimensions, _this.dimensions) || other.dimensions == _this.dimensions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VenueResource;
  return Object.hash(runtimeType,_this.id,_this.code,_this.name,_this.resourceType,_this.surfaceType,_this.dimensions);
}

@override
String toString() {
  final _this = this as VenueResource;
  return 'VenueResource(id: ${_this.id}, code: ${_this.code}, name: ${_this.name}, resourceType: ${_this.resourceType}, surfaceType: ${_this.surfaceType}, dimensions: ${_this.dimensions})';
}


}

/// @nodoc
abstract mixin class $VenueResourceCopyWith<$Res>  {
  factory $VenueResourceCopyWith(VenueResource value, $Res Function(VenueResource) _then) = _$VenueResourceCopyWithImpl;
@useResult
$Res call({
 String id, String code, String name, String resourceType, String surfaceType, String dimensions
});




}
/// @nodoc
class _$VenueResourceCopyWithImpl<$Res>
    implements $VenueResourceCopyWith<$Res> {
  _$VenueResourceCopyWithImpl(this._self, this._then);

  final VenueResource _self;
  final $Res Function(VenueResource) _then;

/// Create a copy of VenueResource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? resourceType = null,Object? surfaceType = null,Object? dimensions = null,}) {
  return _then(VenueResource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,surfaceType: null == surfaceType ? _self.surfaceType : surfaceType // ignore: cast_nullable_to_non_nullable
as String,dimensions: null == dimensions ? _self.dimensions : dimensions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VenueResource].
extension VenueResourcePatterns on VenueResource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VenueResource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VenueResource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VenueResource value)  $default,){
final _that = this;
switch (_that) {
case _VenueResource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VenueResource value)?  $default,){
final _that = this;
switch (_that) {
case _VenueResource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String resourceType,  String surfaceType,  String dimensions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VenueResource() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.resourceType,_that.surfaceType,_that.dimensions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String resourceType,  String surfaceType,  String dimensions)  $default,) {final _that = this;
switch (_that) {
case _VenueResource():
return $default(_that.id,_that.code,_that.name,_that.resourceType,_that.surfaceType,_that.dimensions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String name,  String resourceType,  String surfaceType,  String dimensions)?  $default,) {final _that = this;
switch (_that) {
case _VenueResource() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.resourceType,_that.surfaceType,_that.dimensions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VenueResource implements VenueResource {
  const _VenueResource({required this.id, required this.code, required this.name, this.resourceType = 'GROUND', this.surfaceType = '', this.dimensions = ''});
  factory _VenueResource.fromJson(Map<String, dynamic> json) => _$VenueResourceFromJson(json);

@override final  String id;
@override final  String code;
@override final  String name;
@override@JsonKey() final  String resourceType;
@override@JsonKey() final  String surfaceType;
@override@JsonKey() final  String dimensions;

/// Create a copy of VenueResource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VenueResourceCopyWith<_VenueResource> get copyWith => __$VenueResourceCopyWithImpl<_VenueResource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VenueResourceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VenueResource&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.surfaceType, surfaceType) || other.surfaceType == surfaceType)&&(identical(other.dimensions, dimensions) || other.dimensions == dimensions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,name,resourceType,surfaceType,dimensions);
}

@override
String toString() {
    return 'VenueResource(id: $id, code: $code, name: $name, resourceType: $resourceType, surfaceType: $surfaceType, dimensions: $dimensions)';
}


}

/// @nodoc
abstract mixin class _$VenueResourceCopyWith<$Res> implements $VenueResourceCopyWith<$Res> {
  factory _$VenueResourceCopyWith(_VenueResource value, $Res Function(_VenueResource) _then) = __$VenueResourceCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String name, String resourceType, String surfaceType, String dimensions
});




}
/// @nodoc
class __$VenueResourceCopyWithImpl<$Res>
    implements _$VenueResourceCopyWith<$Res> {
  __$VenueResourceCopyWithImpl(this._self, this._then);

  final _VenueResource _self;
  final $Res Function(_VenueResource) _then;

/// Create a copy of VenueResource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? resourceType = null,Object? surfaceType = null,Object? dimensions = null,}) {
  return _then(_VenueResource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,surfaceType: null == surfaceType ? _self.surfaceType : surfaceType // ignore: cast_nullable_to_non_nullable
as String,dimensions: null == dimensions ? _self.dimensions : dimensions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$VenuePackage {

 String get id; String get code; String get name; String get description; bool get isWholeVenue; double get bundleMultiplier; List<String> get resourceIds;
/// Create a copy of VenuePackage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VenuePackageCopyWith<VenuePackage> get copyWith => _$VenuePackageCopyWithImpl<VenuePackage>(this as VenuePackage, _$identity);

  /// Serializes this VenuePackage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VenuePackage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VenuePackage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.isWholeVenue, _this.isWholeVenue) || other.isWholeVenue == _this.isWholeVenue)&&(identical(other.bundleMultiplier, _this.bundleMultiplier) || other.bundleMultiplier == _this.bundleMultiplier)&&const DeepCollectionEquality().equals(other.resourceIds, _this.resourceIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VenuePackage;
  return Object.hash(runtimeType,_this.id,_this.code,_this.name,_this.description,_this.isWholeVenue,_this.bundleMultiplier,const DeepCollectionEquality().hash(_this.resourceIds));
}

@override
String toString() {
  final _this = this as VenuePackage;
  return 'VenuePackage(id: ${_this.id}, code: ${_this.code}, name: ${_this.name}, description: ${_this.description}, isWholeVenue: ${_this.isWholeVenue}, bundleMultiplier: ${_this.bundleMultiplier}, resourceIds: ${_this.resourceIds})';
}


}

/// @nodoc
abstract mixin class $VenuePackageCopyWith<$Res>  {
  factory $VenuePackageCopyWith(VenuePackage value, $Res Function(VenuePackage) _then) = _$VenuePackageCopyWithImpl;
@useResult
$Res call({
 String id, String code, String name, String description, bool isWholeVenue, double bundleMultiplier, List<String> resourceIds
});




}
/// @nodoc
class _$VenuePackageCopyWithImpl<$Res>
    implements $VenuePackageCopyWith<$Res> {
  _$VenuePackageCopyWithImpl(this._self, this._then);

  final VenuePackage _self;
  final $Res Function(VenuePackage) _then;

/// Create a copy of VenuePackage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? description = null,Object? isWholeVenue = null,Object? bundleMultiplier = null,Object? resourceIds = null,}) {
  return _then(VenuePackage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isWholeVenue: null == isWholeVenue ? _self.isWholeVenue : isWholeVenue // ignore: cast_nullable_to_non_nullable
as bool,bundleMultiplier: null == bundleMultiplier ? _self.bundleMultiplier : bundleMultiplier // ignore: cast_nullable_to_non_nullable
as double,resourceIds: null == resourceIds ? _self.resourceIds : resourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [VenuePackage].
extension VenuePackagePatterns on VenuePackage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VenuePackage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VenuePackage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VenuePackage value)  $default,){
final _that = this;
switch (_that) {
case _VenuePackage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VenuePackage value)?  $default,){
final _that = this;
switch (_that) {
case _VenuePackage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String description,  bool isWholeVenue,  double bundleMultiplier,  List<String> resourceIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VenuePackage() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.description,_that.isWholeVenue,_that.bundleMultiplier,_that.resourceIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String description,  bool isWholeVenue,  double bundleMultiplier,  List<String> resourceIds)  $default,) {final _that = this;
switch (_that) {
case _VenuePackage():
return $default(_that.id,_that.code,_that.name,_that.description,_that.isWholeVenue,_that.bundleMultiplier,_that.resourceIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String name,  String description,  bool isWholeVenue,  double bundleMultiplier,  List<String> resourceIds)?  $default,) {final _that = this;
switch (_that) {
case _VenuePackage() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.description,_that.isWholeVenue,_that.bundleMultiplier,_that.resourceIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VenuePackage implements VenuePackage {
  const _VenuePackage({required this.id, required this.code, required this.name, this.description = '', this.isWholeVenue = false, this.bundleMultiplier = 1.0,  List<String> resourceIds = const []}): _resourceIds = resourceIds;
  factory _VenuePackage.fromJson(Map<String, dynamic> json) => _$VenuePackageFromJson(json);

@override final  String id;
@override final  String code;
@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  bool isWholeVenue;
@override@JsonKey() final  double bundleMultiplier;
 final  List<String> _resourceIds;
@override@JsonKey() List<String> get resourceIds {
  if (_resourceIds is EqualUnmodifiableListView) return _resourceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_resourceIds);
}


/// Create a copy of VenuePackage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VenuePackageCopyWith<_VenuePackage> get copyWith => __$VenuePackageCopyWithImpl<_VenuePackage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VenuePackageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VenuePackage&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isWholeVenue, isWholeVenue) || other.isWholeVenue == isWholeVenue)&&(identical(other.bundleMultiplier, bundleMultiplier) || other.bundleMultiplier == bundleMultiplier)&&const DeepCollectionEquality().equals(other.resourceIds, _resourceIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,name,description,isWholeVenue,bundleMultiplier,const DeepCollectionEquality().hash(_resourceIds));
}

@override
String toString() {
    return 'VenuePackage(id: $id, code: $code, name: $name, description: $description, isWholeVenue: $isWholeVenue, bundleMultiplier: $bundleMultiplier, resourceIds: $resourceIds)';
}


}

/// @nodoc
abstract mixin class _$VenuePackageCopyWith<$Res> implements $VenuePackageCopyWith<$Res> {
  factory _$VenuePackageCopyWith(_VenuePackage value, $Res Function(_VenuePackage) _then) = __$VenuePackageCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String name, String description, bool isWholeVenue, double bundleMultiplier, List<String> resourceIds
});




}
/// @nodoc
class __$VenuePackageCopyWithImpl<$Res>
    implements _$VenuePackageCopyWith<$Res> {
  __$VenuePackageCopyWithImpl(this._self, this._then);

  final _VenuePackage _self;
  final $Res Function(_VenuePackage) _then;

/// Create a copy of VenuePackage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? description = null,Object? isWholeVenue = null,Object? bundleMultiplier = null,Object? resourceIds = null,}) {
  return _then(_VenuePackage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isWholeVenue: null == isWholeVenue ? _self.isWholeVenue : isWholeVenue // ignore: cast_nullable_to_non_nullable
as bool,bundleMultiplier: null == bundleMultiplier ? _self.bundleMultiplier : bundleMultiplier // ignore: cast_nullable_to_non_nullable
as double,resourceIds: null == resourceIds ? _self._resourceIds : resourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$CancelTier {

 int get minHoursBefore; int get refundPercent;
/// Create a copy of CancelTier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancelTierCopyWith<CancelTier> get copyWith => _$CancelTierCopyWithImpl<CancelTier>(this as CancelTier, _$identity);

  /// Serializes this CancelTier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CancelTier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelTier&&(identical(other.minHoursBefore, _this.minHoursBefore) || other.minHoursBefore == _this.minHoursBefore)&&(identical(other.refundPercent, _this.refundPercent) || other.refundPercent == _this.refundPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CancelTier;
  return Object.hash(runtimeType,_this.minHoursBefore,_this.refundPercent);
}

@override
String toString() {
  final _this = this as CancelTier;
  return 'CancelTier(minHoursBefore: ${_this.minHoursBefore}, refundPercent: ${_this.refundPercent})';
}


}

/// @nodoc
abstract mixin class $CancelTierCopyWith<$Res>  {
  factory $CancelTierCopyWith(CancelTier value, $Res Function(CancelTier) _then) = _$CancelTierCopyWithImpl;
@useResult
$Res call({
 int minHoursBefore, int refundPercent
});




}
/// @nodoc
class _$CancelTierCopyWithImpl<$Res>
    implements $CancelTierCopyWith<$Res> {
  _$CancelTierCopyWithImpl(this._self, this._then);

  final CancelTier _self;
  final $Res Function(CancelTier) _then;

/// Create a copy of CancelTier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minHoursBefore = null,Object? refundPercent = null,}) {
  return _then(CancelTier(
minHoursBefore: null == minHoursBefore ? _self.minHoursBefore : minHoursBefore // ignore: cast_nullable_to_non_nullable
as int,refundPercent: null == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CancelTier].
extension CancelTierPatterns on CancelTier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CancelTier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CancelTier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CancelTier value)  $default,){
final _that = this;
switch (_that) {
case _CancelTier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CancelTier value)?  $default,){
final _that = this;
switch (_that) {
case _CancelTier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minHoursBefore,  int refundPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CancelTier() when $default != null:
return $default(_that.minHoursBefore,_that.refundPercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int minHoursBefore,  int refundPercent)  $default,) {final _that = this;
switch (_that) {
case _CancelTier():
return $default(_that.minHoursBefore,_that.refundPercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int minHoursBefore,  int refundPercent)?  $default,) {final _that = this;
switch (_that) {
case _CancelTier() when $default != null:
return $default(_that.minHoursBefore,_that.refundPercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CancelTier implements CancelTier {
  const _CancelTier({required this.minHoursBefore, required this.refundPercent});
  factory _CancelTier.fromJson(Map<String, dynamic> json) => _$CancelTierFromJson(json);

@override final  int minHoursBefore;
@override final  int refundPercent;

/// Create a copy of CancelTier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancelTierCopyWith<_CancelTier> get copyWith => __$CancelTierCopyWithImpl<_CancelTier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CancelTierToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelTier&&(identical(other.minHoursBefore, minHoursBefore) || other.minHoursBefore == minHoursBefore)&&(identical(other.refundPercent, refundPercent) || other.refundPercent == refundPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,minHoursBefore,refundPercent);
}

@override
String toString() {
    return 'CancelTier(minHoursBefore: $minHoursBefore, refundPercent: $refundPercent)';
}


}

/// @nodoc
abstract mixin class _$CancelTierCopyWith<$Res> implements $CancelTierCopyWith<$Res> {
  factory _$CancelTierCopyWith(_CancelTier value, $Res Function(_CancelTier) _then) = __$CancelTierCopyWithImpl;
@override @useResult
$Res call({
 int minHoursBefore, int refundPercent
});




}
/// @nodoc
class __$CancelTierCopyWithImpl<$Res>
    implements _$CancelTierCopyWith<$Res> {
  __$CancelTierCopyWithImpl(this._self, this._then);

  final _CancelTier _self;
  final $Res Function(_CancelTier) _then;

/// Create a copy of CancelTier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minHoursBefore = null,Object? refundPercent = null,}) {
  return _then(_CancelTier(
minHoursBefore: null == minHoursBefore ? _self.minHoursBefore : minHoursBefore // ignore: cast_nullable_to_non_nullable
as int,refundPercent: null == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$VenuePolicies {

 int get advanceBookingDays; int get slotStepMinutes; int get minBookingMinutes; int get maxBookingMinutes; int get lateArrivalGraceMinutes; int get approvalDeadlineMinutes; String get reservationFeeMode; List<CancelTier> get cancelPolicy;
/// Create a copy of VenuePolicies
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VenuePoliciesCopyWith<VenuePolicies> get copyWith => _$VenuePoliciesCopyWithImpl<VenuePolicies>(this as VenuePolicies, _$identity);

  /// Serializes this VenuePolicies to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VenuePolicies;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VenuePolicies&&(identical(other.advanceBookingDays, _this.advanceBookingDays) || other.advanceBookingDays == _this.advanceBookingDays)&&(identical(other.slotStepMinutes, _this.slotStepMinutes) || other.slotStepMinutes == _this.slotStepMinutes)&&(identical(other.minBookingMinutes, _this.minBookingMinutes) || other.minBookingMinutes == _this.minBookingMinutes)&&(identical(other.maxBookingMinutes, _this.maxBookingMinutes) || other.maxBookingMinutes == _this.maxBookingMinutes)&&(identical(other.lateArrivalGraceMinutes, _this.lateArrivalGraceMinutes) || other.lateArrivalGraceMinutes == _this.lateArrivalGraceMinutes)&&(identical(other.approvalDeadlineMinutes, _this.approvalDeadlineMinutes) || other.approvalDeadlineMinutes == _this.approvalDeadlineMinutes)&&(identical(other.reservationFeeMode, _this.reservationFeeMode) || other.reservationFeeMode == _this.reservationFeeMode)&&const DeepCollectionEquality().equals(other.cancelPolicy, _this.cancelPolicy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VenuePolicies;
  return Object.hash(runtimeType,_this.advanceBookingDays,_this.slotStepMinutes,_this.minBookingMinutes,_this.maxBookingMinutes,_this.lateArrivalGraceMinutes,_this.approvalDeadlineMinutes,_this.reservationFeeMode,const DeepCollectionEquality().hash(_this.cancelPolicy));
}

@override
String toString() {
  final _this = this as VenuePolicies;
  return 'VenuePolicies(advanceBookingDays: ${_this.advanceBookingDays}, slotStepMinutes: ${_this.slotStepMinutes}, minBookingMinutes: ${_this.minBookingMinutes}, maxBookingMinutes: ${_this.maxBookingMinutes}, lateArrivalGraceMinutes: ${_this.lateArrivalGraceMinutes}, approvalDeadlineMinutes: ${_this.approvalDeadlineMinutes}, reservationFeeMode: ${_this.reservationFeeMode}, cancelPolicy: ${_this.cancelPolicy})';
}


}

/// @nodoc
abstract mixin class $VenuePoliciesCopyWith<$Res>  {
  factory $VenuePoliciesCopyWith(VenuePolicies value, $Res Function(VenuePolicies) _then) = _$VenuePoliciesCopyWithImpl;
@useResult
$Res call({
 int advanceBookingDays, int slotStepMinutes, int minBookingMinutes, int maxBookingMinutes, int lateArrivalGraceMinutes, int approvalDeadlineMinutes, String reservationFeeMode, List<CancelTier> cancelPolicy
});




}
/// @nodoc
class _$VenuePoliciesCopyWithImpl<$Res>
    implements $VenuePoliciesCopyWith<$Res> {
  _$VenuePoliciesCopyWithImpl(this._self, this._then);

  final VenuePolicies _self;
  final $Res Function(VenuePolicies) _then;

/// Create a copy of VenuePolicies
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? advanceBookingDays = null,Object? slotStepMinutes = null,Object? minBookingMinutes = null,Object? maxBookingMinutes = null,Object? lateArrivalGraceMinutes = null,Object? approvalDeadlineMinutes = null,Object? reservationFeeMode = null,Object? cancelPolicy = null,}) {
  return _then(VenuePolicies(
advanceBookingDays: null == advanceBookingDays ? _self.advanceBookingDays : advanceBookingDays // ignore: cast_nullable_to_non_nullable
as int,slotStepMinutes: null == slotStepMinutes ? _self.slotStepMinutes : slotStepMinutes // ignore: cast_nullable_to_non_nullable
as int,minBookingMinutes: null == minBookingMinutes ? _self.minBookingMinutes : minBookingMinutes // ignore: cast_nullable_to_non_nullable
as int,maxBookingMinutes: null == maxBookingMinutes ? _self.maxBookingMinutes : maxBookingMinutes // ignore: cast_nullable_to_non_nullable
as int,lateArrivalGraceMinutes: null == lateArrivalGraceMinutes ? _self.lateArrivalGraceMinutes : lateArrivalGraceMinutes // ignore: cast_nullable_to_non_nullable
as int,approvalDeadlineMinutes: null == approvalDeadlineMinutes ? _self.approvalDeadlineMinutes : approvalDeadlineMinutes // ignore: cast_nullable_to_non_nullable
as int,reservationFeeMode: null == reservationFeeMode ? _self.reservationFeeMode : reservationFeeMode // ignore: cast_nullable_to_non_nullable
as String,cancelPolicy: null == cancelPolicy ? _self.cancelPolicy : cancelPolicy // ignore: cast_nullable_to_non_nullable
as List<CancelTier>,
  ));
}

}


/// Adds pattern-matching-related methods to [VenuePolicies].
extension VenuePoliciesPatterns on VenuePolicies {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VenuePolicies value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VenuePolicies() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VenuePolicies value)  $default,){
final _that = this;
switch (_that) {
case _VenuePolicies():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VenuePolicies value)?  $default,){
final _that = this;
switch (_that) {
case _VenuePolicies() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int advanceBookingDays,  int slotStepMinutes,  int minBookingMinutes,  int maxBookingMinutes,  int lateArrivalGraceMinutes,  int approvalDeadlineMinutes,  String reservationFeeMode,  List<CancelTier> cancelPolicy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VenuePolicies() when $default != null:
return $default(_that.advanceBookingDays,_that.slotStepMinutes,_that.minBookingMinutes,_that.maxBookingMinutes,_that.lateArrivalGraceMinutes,_that.approvalDeadlineMinutes,_that.reservationFeeMode,_that.cancelPolicy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int advanceBookingDays,  int slotStepMinutes,  int minBookingMinutes,  int maxBookingMinutes,  int lateArrivalGraceMinutes,  int approvalDeadlineMinutes,  String reservationFeeMode,  List<CancelTier> cancelPolicy)  $default,) {final _that = this;
switch (_that) {
case _VenuePolicies():
return $default(_that.advanceBookingDays,_that.slotStepMinutes,_that.minBookingMinutes,_that.maxBookingMinutes,_that.lateArrivalGraceMinutes,_that.approvalDeadlineMinutes,_that.reservationFeeMode,_that.cancelPolicy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int advanceBookingDays,  int slotStepMinutes,  int minBookingMinutes,  int maxBookingMinutes,  int lateArrivalGraceMinutes,  int approvalDeadlineMinutes,  String reservationFeeMode,  List<CancelTier> cancelPolicy)?  $default,) {final _that = this;
switch (_that) {
case _VenuePolicies() when $default != null:
return $default(_that.advanceBookingDays,_that.slotStepMinutes,_that.minBookingMinutes,_that.maxBookingMinutes,_that.lateArrivalGraceMinutes,_that.approvalDeadlineMinutes,_that.reservationFeeMode,_that.cancelPolicy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VenuePolicies implements VenuePolicies {
  const _VenuePolicies({this.advanceBookingDays = 7, this.slotStepMinutes = 60, this.minBookingMinutes = 60, this.maxBookingMinutes = 360, this.lateArrivalGraceMinutes = 15, this.approvalDeadlineMinutes = 15, this.reservationFeeMode = 'OPTIONAL',  List<CancelTier> cancelPolicy = const []}): _cancelPolicy = cancelPolicy;
  factory _VenuePolicies.fromJson(Map<String, dynamic> json) => _$VenuePoliciesFromJson(json);

@override@JsonKey() final  int advanceBookingDays;
@override@JsonKey() final  int slotStepMinutes;
@override@JsonKey() final  int minBookingMinutes;
@override@JsonKey() final  int maxBookingMinutes;
@override@JsonKey() final  int lateArrivalGraceMinutes;
@override@JsonKey() final  int approvalDeadlineMinutes;
@override@JsonKey() final  String reservationFeeMode;
 final  List<CancelTier> _cancelPolicy;
@override@JsonKey() List<CancelTier> get cancelPolicy {
  if (_cancelPolicy is EqualUnmodifiableListView) return _cancelPolicy;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cancelPolicy);
}


/// Create a copy of VenuePolicies
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VenuePoliciesCopyWith<_VenuePolicies> get copyWith => __$VenuePoliciesCopyWithImpl<_VenuePolicies>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VenuePoliciesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VenuePolicies&&(identical(other.advanceBookingDays, advanceBookingDays) || other.advanceBookingDays == advanceBookingDays)&&(identical(other.slotStepMinutes, slotStepMinutes) || other.slotStepMinutes == slotStepMinutes)&&(identical(other.minBookingMinutes, minBookingMinutes) || other.minBookingMinutes == minBookingMinutes)&&(identical(other.maxBookingMinutes, maxBookingMinutes) || other.maxBookingMinutes == maxBookingMinutes)&&(identical(other.lateArrivalGraceMinutes, lateArrivalGraceMinutes) || other.lateArrivalGraceMinutes == lateArrivalGraceMinutes)&&(identical(other.approvalDeadlineMinutes, approvalDeadlineMinutes) || other.approvalDeadlineMinutes == approvalDeadlineMinutes)&&(identical(other.reservationFeeMode, reservationFeeMode) || other.reservationFeeMode == reservationFeeMode)&&const DeepCollectionEquality().equals(other.cancelPolicy, _cancelPolicy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,advanceBookingDays,slotStepMinutes,minBookingMinutes,maxBookingMinutes,lateArrivalGraceMinutes,approvalDeadlineMinutes,reservationFeeMode,const DeepCollectionEquality().hash(_cancelPolicy));
}

@override
String toString() {
    return 'VenuePolicies(advanceBookingDays: $advanceBookingDays, slotStepMinutes: $slotStepMinutes, minBookingMinutes: $minBookingMinutes, maxBookingMinutes: $maxBookingMinutes, lateArrivalGraceMinutes: $lateArrivalGraceMinutes, approvalDeadlineMinutes: $approvalDeadlineMinutes, reservationFeeMode: $reservationFeeMode, cancelPolicy: $cancelPolicy)';
}


}

/// @nodoc
abstract mixin class _$VenuePoliciesCopyWith<$Res> implements $VenuePoliciesCopyWith<$Res> {
  factory _$VenuePoliciesCopyWith(_VenuePolicies value, $Res Function(_VenuePolicies) _then) = __$VenuePoliciesCopyWithImpl;
@override @useResult
$Res call({
 int advanceBookingDays, int slotStepMinutes, int minBookingMinutes, int maxBookingMinutes, int lateArrivalGraceMinutes, int approvalDeadlineMinutes, String reservationFeeMode, List<CancelTier> cancelPolicy
});




}
/// @nodoc
class __$VenuePoliciesCopyWithImpl<$Res>
    implements _$VenuePoliciesCopyWith<$Res> {
  __$VenuePoliciesCopyWithImpl(this._self, this._then);

  final _VenuePolicies _self;
  final $Res Function(_VenuePolicies) _then;

/// Create a copy of VenuePolicies
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? advanceBookingDays = null,Object? slotStepMinutes = null,Object? minBookingMinutes = null,Object? maxBookingMinutes = null,Object? lateArrivalGraceMinutes = null,Object? approvalDeadlineMinutes = null,Object? reservationFeeMode = null,Object? cancelPolicy = null,}) {
  return _then(_VenuePolicies(
advanceBookingDays: null == advanceBookingDays ? _self.advanceBookingDays : advanceBookingDays // ignore: cast_nullable_to_non_nullable
as int,slotStepMinutes: null == slotStepMinutes ? _self.slotStepMinutes : slotStepMinutes // ignore: cast_nullable_to_non_nullable
as int,minBookingMinutes: null == minBookingMinutes ? _self.minBookingMinutes : minBookingMinutes // ignore: cast_nullable_to_non_nullable
as int,maxBookingMinutes: null == maxBookingMinutes ? _self.maxBookingMinutes : maxBookingMinutes // ignore: cast_nullable_to_non_nullable
as int,lateArrivalGraceMinutes: null == lateArrivalGraceMinutes ? _self.lateArrivalGraceMinutes : lateArrivalGraceMinutes // ignore: cast_nullable_to_non_nullable
as int,approvalDeadlineMinutes: null == approvalDeadlineMinutes ? _self.approvalDeadlineMinutes : approvalDeadlineMinutes // ignore: cast_nullable_to_non_nullable
as int,reservationFeeMode: null == reservationFeeMode ? _self.reservationFeeMode : reservationFeeMode // ignore: cast_nullable_to_non_nullable
as String,cancelPolicy: null == cancelPolicy ? _self._cancelPolicy : cancelPolicy // ignore: cast_nullable_to_non_nullable
as List<CancelTier>,
  ));
}


}


/// @nodoc
mixin _$VerifiedReview {

 String get id; int get rating; String get comment; DateTime get createdAt;
/// Create a copy of VerifiedReview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifiedReviewCopyWith<VerifiedReview> get copyWith => _$VerifiedReviewCopyWithImpl<VerifiedReview>(this as VerifiedReview, _$identity);

  /// Serializes this VerifiedReview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VerifiedReview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifiedReview&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VerifiedReview;
  return Object.hash(runtimeType,_this.id,_this.rating,_this.comment,_this.createdAt);
}

@override
String toString() {
  final _this = this as VerifiedReview;
  return 'VerifiedReview(id: ${_this.id}, rating: ${_this.rating}, comment: ${_this.comment}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $VerifiedReviewCopyWith<$Res>  {
  factory $VerifiedReviewCopyWith(VerifiedReview value, $Res Function(VerifiedReview) _then) = _$VerifiedReviewCopyWithImpl;
@useResult
$Res call({
 String id, int rating, String comment, DateTime createdAt
});




}
/// @nodoc
class _$VerifiedReviewCopyWithImpl<$Res>
    implements $VerifiedReviewCopyWith<$Res> {
  _$VerifiedReviewCopyWithImpl(this._self, this._then);

  final VerifiedReview _self;
  final $Res Function(VerifiedReview) _then;

/// Create a copy of VerifiedReview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rating = null,Object? comment = null,Object? createdAt = null,}) {
  return _then(VerifiedReview(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [VerifiedReview].
extension VerifiedReviewPatterns on VerifiedReview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifiedReview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifiedReview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifiedReview value)  $default,){
final _that = this;
switch (_that) {
case _VerifiedReview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifiedReview value)?  $default,){
final _that = this;
switch (_that) {
case _VerifiedReview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int rating,  String comment,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifiedReview() when $default != null:
return $default(_that.id,_that.rating,_that.comment,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int rating,  String comment,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _VerifiedReview():
return $default(_that.id,_that.rating,_that.comment,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int rating,  String comment,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _VerifiedReview() when $default != null:
return $default(_that.id,_that.rating,_that.comment,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerifiedReview implements VerifiedReview {
  const _VerifiedReview({required this.id, required this.rating, this.comment = '', required this.createdAt});
  factory _VerifiedReview.fromJson(Map<String, dynamic> json) => _$VerifiedReviewFromJson(json);

@override final  String id;
@override final  int rating;
@override@JsonKey() final  String comment;
@override final  DateTime createdAt;

/// Create a copy of VerifiedReview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifiedReviewCopyWith<_VerifiedReview> get copyWith => __$VerifiedReviewCopyWithImpl<_VerifiedReview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerifiedReviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifiedReview&&(identical(other.id, id) || other.id == id)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,rating,comment,createdAt);
}

@override
String toString() {
    return 'VerifiedReview(id: $id, rating: $rating, comment: $comment, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$VerifiedReviewCopyWith<$Res> implements $VerifiedReviewCopyWith<$Res> {
  factory _$VerifiedReviewCopyWith(_VerifiedReview value, $Res Function(_VerifiedReview) _then) = __$VerifiedReviewCopyWithImpl;
@override @useResult
$Res call({
 String id, int rating, String comment, DateTime createdAt
});




}
/// @nodoc
class __$VerifiedReviewCopyWithImpl<$Res>
    implements _$VerifiedReviewCopyWith<$Res> {
  __$VerifiedReviewCopyWithImpl(this._self, this._then);

  final _VerifiedReview _self;
  final $Res Function(_VerifiedReview) _then;

/// Create a copy of VerifiedReview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rating = null,Object? comment = null,Object? createdAt = null,}) {
  return _then(_VerifiedReview(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$VenueDetailPayload {

 String get id; String get slug; String get name; String get description; String get address; String get city; String get locality; String? get googleMapsUrl; double? get lat; double? get lng; String get timezone; String get supportPhone; List<String> get photos; List<String> get amenities; double get ratingAvg; int get ratingCount; VenuePolicies get policies; List<VenueResource> get resources; List<VenuePackage> get packages; List<VerifiedReview> get recentReviews;
/// Create a copy of VenueDetailPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VenueDetailPayloadCopyWith<VenueDetailPayload> get copyWith => _$VenueDetailPayloadCopyWithImpl<VenueDetailPayload>(this as VenueDetailPayload, _$identity);

  /// Serializes this VenueDetailPayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VenueDetailPayload;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VenueDetailPayload&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.locality, _this.locality) || other.locality == _this.locality)&&(identical(other.googleMapsUrl, _this.googleMapsUrl) || other.googleMapsUrl == _this.googleMapsUrl)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.supportPhone, _this.supportPhone) || other.supportPhone == _this.supportPhone)&&const DeepCollectionEquality().equals(other.photos, _this.photos)&&const DeepCollectionEquality().equals(other.amenities, _this.amenities)&&(identical(other.ratingAvg, _this.ratingAvg) || other.ratingAvg == _this.ratingAvg)&&(identical(other.ratingCount, _this.ratingCount) || other.ratingCount == _this.ratingCount)&&(identical(other.policies, _this.policies) || other.policies == _this.policies)&&const DeepCollectionEquality().equals(other.resources, _this.resources)&&const DeepCollectionEquality().equals(other.packages, _this.packages)&&const DeepCollectionEquality().equals(other.recentReviews, _this.recentReviews));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VenueDetailPayload;
  return Object.hashAll([runtimeType,_this.id,_this.slug,_this.name,_this.description,_this.address,_this.city,_this.locality,_this.googleMapsUrl,_this.lat,_this.lng,_this.timezone,_this.supportPhone,const DeepCollectionEquality().hash(_this.photos),const DeepCollectionEquality().hash(_this.amenities),_this.ratingAvg,_this.ratingCount,_this.policies,const DeepCollectionEquality().hash(_this.resources),const DeepCollectionEquality().hash(_this.packages),const DeepCollectionEquality().hash(_this.recentReviews)]);
}

@override
String toString() {
  final _this = this as VenueDetailPayload;
  return 'VenueDetailPayload(id: ${_this.id}, slug: ${_this.slug}, name: ${_this.name}, description: ${_this.description}, address: ${_this.address}, city: ${_this.city}, locality: ${_this.locality}, googleMapsUrl: ${_this.googleMapsUrl}, lat: ${_this.lat}, lng: ${_this.lng}, timezone: ${_this.timezone}, supportPhone: ${_this.supportPhone}, photos: ${_this.photos}, amenities: ${_this.amenities}, ratingAvg: ${_this.ratingAvg}, ratingCount: ${_this.ratingCount}, policies: ${_this.policies}, resources: ${_this.resources}, packages: ${_this.packages}, recentReviews: ${_this.recentReviews})';
}


}

/// @nodoc
abstract mixin class $VenueDetailPayloadCopyWith<$Res>  {
  factory $VenueDetailPayloadCopyWith(VenueDetailPayload value, $Res Function(VenueDetailPayload) _then) = _$VenueDetailPayloadCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String name, String description, String address, String city, String locality, String? googleMapsUrl, double? lat, double? lng, String timezone, String supportPhone, List<String> photos, List<String> amenities, double ratingAvg, int ratingCount, VenuePolicies policies, List<VenueResource> resources, List<VenuePackage> packages, List<VerifiedReview> recentReviews
});


$VenuePoliciesCopyWith<$Res> get policies;

}
/// @nodoc
class _$VenueDetailPayloadCopyWithImpl<$Res>
    implements $VenueDetailPayloadCopyWith<$Res> {
  _$VenueDetailPayloadCopyWithImpl(this._self, this._then);

  final VenueDetailPayload _self;
  final $Res Function(VenueDetailPayload) _then;

/// Create a copy of VenueDetailPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? description = null,Object? address = null,Object? city = null,Object? locality = null,Object? googleMapsUrl = freezed,Object? lat = freezed,Object? lng = freezed,Object? timezone = null,Object? supportPhone = null,Object? photos = null,Object? amenities = null,Object? ratingAvg = null,Object? ratingCount = null,Object? policies = null,Object? resources = null,Object? packages = null,Object? recentReviews = null,}) {
  return _then(VenueDetailPayload(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,locality: null == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String,googleMapsUrl: freezed == googleMapsUrl ? _self.googleMapsUrl : googleMapsUrl // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,supportPhone: null == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,amenities: null == amenities ? _self.amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,ratingAvg: null == ratingAvg ? _self.ratingAvg : ratingAvg // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,policies: null == policies ? _self.policies : policies // ignore: cast_nullable_to_non_nullable
as VenuePolicies,resources: null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as List<VenueResource>,packages: null == packages ? _self.packages : packages // ignore: cast_nullable_to_non_nullable
as List<VenuePackage>,recentReviews: null == recentReviews ? _self.recentReviews : recentReviews // ignore: cast_nullable_to_non_nullable
as List<VerifiedReview>,
  ));
}
/// Create a copy of VenueDetailPayload
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VenuePoliciesCopyWith<$Res> get policies {
  
  return $VenuePoliciesCopyWith<$Res>(_self.policies, (value) {
    return _then(_self.copyWith(policies: value));
  });
}
}


/// Adds pattern-matching-related methods to [VenueDetailPayload].
extension VenueDetailPayloadPatterns on VenueDetailPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VenueDetailPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VenueDetailPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VenueDetailPayload value)  $default,){
final _that = this;
switch (_that) {
case _VenueDetailPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VenueDetailPayload value)?  $default,){
final _that = this;
switch (_that) {
case _VenueDetailPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String description,  String address,  String city,  String locality,  String? googleMapsUrl,  double? lat,  double? lng,  String timezone,  String supportPhone,  List<String> photos,  List<String> amenities,  double ratingAvg,  int ratingCount,  VenuePolicies policies,  List<VenueResource> resources,  List<VenuePackage> packages,  List<VerifiedReview> recentReviews)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VenueDetailPayload() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.description,_that.address,_that.city,_that.locality,_that.googleMapsUrl,_that.lat,_that.lng,_that.timezone,_that.supportPhone,_that.photos,_that.amenities,_that.ratingAvg,_that.ratingCount,_that.policies,_that.resources,_that.packages,_that.recentReviews);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String description,  String address,  String city,  String locality,  String? googleMapsUrl,  double? lat,  double? lng,  String timezone,  String supportPhone,  List<String> photos,  List<String> amenities,  double ratingAvg,  int ratingCount,  VenuePolicies policies,  List<VenueResource> resources,  List<VenuePackage> packages,  List<VerifiedReview> recentReviews)  $default,) {final _that = this;
switch (_that) {
case _VenueDetailPayload():
return $default(_that.id,_that.slug,_that.name,_that.description,_that.address,_that.city,_that.locality,_that.googleMapsUrl,_that.lat,_that.lng,_that.timezone,_that.supportPhone,_that.photos,_that.amenities,_that.ratingAvg,_that.ratingCount,_that.policies,_that.resources,_that.packages,_that.recentReviews);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String name,  String description,  String address,  String city,  String locality,  String? googleMapsUrl,  double? lat,  double? lng,  String timezone,  String supportPhone,  List<String> photos,  List<String> amenities,  double ratingAvg,  int ratingCount,  VenuePolicies policies,  List<VenueResource> resources,  List<VenuePackage> packages,  List<VerifiedReview> recentReviews)?  $default,) {final _that = this;
switch (_that) {
case _VenueDetailPayload() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.description,_that.address,_that.city,_that.locality,_that.googleMapsUrl,_that.lat,_that.lng,_that.timezone,_that.supportPhone,_that.photos,_that.amenities,_that.ratingAvg,_that.ratingCount,_that.policies,_that.resources,_that.packages,_that.recentReviews);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VenueDetailPayload implements VenueDetailPayload {
  const _VenueDetailPayload({required this.id, required this.slug, required this.name, this.description = '', this.address = '', this.city = '', this.locality = '', this.googleMapsUrl, this.lat, this.lng, this.timezone = 'Asia/Kolkata', this.supportPhone = '',  List<String> photos = const [],  List<String> amenities = const [], this.ratingAvg = 0, this.ratingCount = 0, this.policies = const VenuePolicies(),  List<VenueResource> resources = const [],  List<VenuePackage> packages = const [],  List<VerifiedReview> recentReviews = const []}): _photos = photos,_amenities = amenities,_resources = resources,_packages = packages,_recentReviews = recentReviews;
  factory _VenueDetailPayload.fromJson(Map<String, dynamic> json) => _$VenueDetailPayloadFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String address;
@override@JsonKey() final  String city;
@override@JsonKey() final  String locality;
@override final  String? googleMapsUrl;
@override final  double? lat;
@override final  double? lng;
@override@JsonKey() final  String timezone;
@override@JsonKey() final  String supportPhone;
 final  List<String> _photos;
@override@JsonKey() List<String> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

 final  List<String> _amenities;
@override@JsonKey() List<String> get amenities {
  if (_amenities is EqualUnmodifiableListView) return _amenities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenities);
}

@override@JsonKey() final  double ratingAvg;
@override@JsonKey() final  int ratingCount;
@override@JsonKey() final  VenuePolicies policies;
 final  List<VenueResource> _resources;
@override@JsonKey() List<VenueResource> get resources {
  if (_resources is EqualUnmodifiableListView) return _resources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_resources);
}

 final  List<VenuePackage> _packages;
@override@JsonKey() List<VenuePackage> get packages {
  if (_packages is EqualUnmodifiableListView) return _packages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_packages);
}

 final  List<VerifiedReview> _recentReviews;
@override@JsonKey() List<VerifiedReview> get recentReviews {
  if (_recentReviews is EqualUnmodifiableListView) return _recentReviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentReviews);
}


/// Create a copy of VenueDetailPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VenueDetailPayloadCopyWith<_VenueDetailPayload> get copyWith => __$VenueDetailPayloadCopyWithImpl<_VenueDetailPayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VenueDetailPayloadToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VenueDetailPayload&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.locality, locality) || other.locality == locality)&&(identical(other.googleMapsUrl, googleMapsUrl) || other.googleMapsUrl == googleMapsUrl)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.supportPhone, supportPhone) || other.supportPhone == supportPhone)&&const DeepCollectionEquality().equals(other.photos, _photos)&&const DeepCollectionEquality().equals(other.amenities, _amenities)&&(identical(other.ratingAvg, ratingAvg) || other.ratingAvg == ratingAvg)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.policies, policies) || other.policies == policies)&&const DeepCollectionEquality().equals(other.resources, _resources)&&const DeepCollectionEquality().equals(other.packages, _packages)&&const DeepCollectionEquality().equals(other.recentReviews, _recentReviews));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,slug,name,description,address,city,locality,googleMapsUrl,lat,lng,timezone,supportPhone,const DeepCollectionEquality().hash(_photos),const DeepCollectionEquality().hash(_amenities),ratingAvg,ratingCount,policies,const DeepCollectionEquality().hash(_resources),const DeepCollectionEquality().hash(_packages),const DeepCollectionEquality().hash(_recentReviews)]);
}

@override
String toString() {
    return 'VenueDetailPayload(id: $id, slug: $slug, name: $name, description: $description, address: $address, city: $city, locality: $locality, googleMapsUrl: $googleMapsUrl, lat: $lat, lng: $lng, timezone: $timezone, supportPhone: $supportPhone, photos: $photos, amenities: $amenities, ratingAvg: $ratingAvg, ratingCount: $ratingCount, policies: $policies, resources: $resources, packages: $packages, recentReviews: $recentReviews)';
}


}

/// @nodoc
abstract mixin class _$VenueDetailPayloadCopyWith<$Res> implements $VenueDetailPayloadCopyWith<$Res> {
  factory _$VenueDetailPayloadCopyWith(_VenueDetailPayload value, $Res Function(_VenueDetailPayload) _then) = __$VenueDetailPayloadCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String name, String description, String address, String city, String locality, String? googleMapsUrl, double? lat, double? lng, String timezone, String supportPhone, List<String> photos, List<String> amenities, double ratingAvg, int ratingCount, VenuePolicies policies, List<VenueResource> resources, List<VenuePackage> packages, List<VerifiedReview> recentReviews
});


@override $VenuePoliciesCopyWith<$Res> get policies;

}
/// @nodoc
class __$VenueDetailPayloadCopyWithImpl<$Res>
    implements _$VenueDetailPayloadCopyWith<$Res> {
  __$VenueDetailPayloadCopyWithImpl(this._self, this._then);

  final _VenueDetailPayload _self;
  final $Res Function(_VenueDetailPayload) _then;

/// Create a copy of VenueDetailPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? description = null,Object? address = null,Object? city = null,Object? locality = null,Object? googleMapsUrl = freezed,Object? lat = freezed,Object? lng = freezed,Object? timezone = null,Object? supportPhone = null,Object? photos = null,Object? amenities = null,Object? ratingAvg = null,Object? ratingCount = null,Object? policies = null,Object? resources = null,Object? packages = null,Object? recentReviews = null,}) {
  return _then(_VenueDetailPayload(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,locality: null == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String,googleMapsUrl: freezed == googleMapsUrl ? _self.googleMapsUrl : googleMapsUrl // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,supportPhone: null == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,ratingAvg: null == ratingAvg ? _self.ratingAvg : ratingAvg // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,policies: null == policies ? _self.policies : policies // ignore: cast_nullable_to_non_nullable
as VenuePolicies,resources: null == resources ? _self._resources : resources // ignore: cast_nullable_to_non_nullable
as List<VenueResource>,packages: null == packages ? _self._packages : packages // ignore: cast_nullable_to_non_nullable
as List<VenuePackage>,recentReviews: null == recentReviews ? _self._recentReviews : recentReviews // ignore: cast_nullable_to_non_nullable
as List<VerifiedReview>,
  ));
}

/// Create a copy of VenueDetailPayload
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VenuePoliciesCopyWith<$Res> get policies {
  
  return $VenuePoliciesCopyWith<$Res>(_self.policies, (value) {
    return _then(_self.copyWith(policies: value));
  });
}
}


/// @nodoc
mixin _$AvailabilitySlotMeta {

 int get offsetMinutes; String get startAtIso; String get endAtIso; bool get isPast;
/// Create a copy of AvailabilitySlotMeta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvailabilitySlotMetaCopyWith<AvailabilitySlotMeta> get copyWith => _$AvailabilitySlotMetaCopyWithImpl<AvailabilitySlotMeta>(this as AvailabilitySlotMeta, _$identity);

  /// Serializes this AvailabilitySlotMeta to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AvailabilitySlotMeta;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvailabilitySlotMeta&&(identical(other.offsetMinutes, _this.offsetMinutes) || other.offsetMinutes == _this.offsetMinutes)&&(identical(other.startAtIso, _this.startAtIso) || other.startAtIso == _this.startAtIso)&&(identical(other.endAtIso, _this.endAtIso) || other.endAtIso == _this.endAtIso)&&(identical(other.isPast, _this.isPast) || other.isPast == _this.isPast));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AvailabilitySlotMeta;
  return Object.hash(runtimeType,_this.offsetMinutes,_this.startAtIso,_this.endAtIso,_this.isPast);
}

@override
String toString() {
  final _this = this as AvailabilitySlotMeta;
  return 'AvailabilitySlotMeta(offsetMinutes: ${_this.offsetMinutes}, startAtIso: ${_this.startAtIso}, endAtIso: ${_this.endAtIso}, isPast: ${_this.isPast})';
}


}

/// @nodoc
abstract mixin class $AvailabilitySlotMetaCopyWith<$Res>  {
  factory $AvailabilitySlotMetaCopyWith(AvailabilitySlotMeta value, $Res Function(AvailabilitySlotMeta) _then) = _$AvailabilitySlotMetaCopyWithImpl;
@useResult
$Res call({
 int offsetMinutes, String startAtIso, String endAtIso, bool isPast
});




}
/// @nodoc
class _$AvailabilitySlotMetaCopyWithImpl<$Res>
    implements $AvailabilitySlotMetaCopyWith<$Res> {
  _$AvailabilitySlotMetaCopyWithImpl(this._self, this._then);

  final AvailabilitySlotMeta _self;
  final $Res Function(AvailabilitySlotMeta) _then;

/// Create a copy of AvailabilitySlotMeta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offsetMinutes = null,Object? startAtIso = null,Object? endAtIso = null,Object? isPast = null,}) {
  return _then(AvailabilitySlotMeta(
offsetMinutes: null == offsetMinutes ? _self.offsetMinutes : offsetMinutes // ignore: cast_nullable_to_non_nullable
as int,startAtIso: null == startAtIso ? _self.startAtIso : startAtIso // ignore: cast_nullable_to_non_nullable
as String,endAtIso: null == endAtIso ? _self.endAtIso : endAtIso // ignore: cast_nullable_to_non_nullable
as String,isPast: null == isPast ? _self.isPast : isPast // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AvailabilitySlotMeta].
extension AvailabilitySlotMetaPatterns on AvailabilitySlotMeta {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvailabilitySlotMeta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvailabilitySlotMeta() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvailabilitySlotMeta value)  $default,){
final _that = this;
switch (_that) {
case _AvailabilitySlotMeta():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvailabilitySlotMeta value)?  $default,){
final _that = this;
switch (_that) {
case _AvailabilitySlotMeta() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int offsetMinutes,  String startAtIso,  String endAtIso,  bool isPast)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvailabilitySlotMeta() when $default != null:
return $default(_that.offsetMinutes,_that.startAtIso,_that.endAtIso,_that.isPast);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int offsetMinutes,  String startAtIso,  String endAtIso,  bool isPast)  $default,) {final _that = this;
switch (_that) {
case _AvailabilitySlotMeta():
return $default(_that.offsetMinutes,_that.startAtIso,_that.endAtIso,_that.isPast);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int offsetMinutes,  String startAtIso,  String endAtIso,  bool isPast)?  $default,) {final _that = this;
switch (_that) {
case _AvailabilitySlotMeta() when $default != null:
return $default(_that.offsetMinutes,_that.startAtIso,_that.endAtIso,_that.isPast);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AvailabilitySlotMeta implements AvailabilitySlotMeta {
  const _AvailabilitySlotMeta({required this.offsetMinutes, required this.startAtIso, required this.endAtIso, required this.isPast});
  factory _AvailabilitySlotMeta.fromJson(Map<String, dynamic> json) => _$AvailabilitySlotMetaFromJson(json);

@override final  int offsetMinutes;
@override final  String startAtIso;
@override final  String endAtIso;
@override final  bool isPast;

/// Create a copy of AvailabilitySlotMeta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvailabilitySlotMetaCopyWith<_AvailabilitySlotMeta> get copyWith => __$AvailabilitySlotMetaCopyWithImpl<_AvailabilitySlotMeta>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AvailabilitySlotMetaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvailabilitySlotMeta&&(identical(other.offsetMinutes, offsetMinutes) || other.offsetMinutes == offsetMinutes)&&(identical(other.startAtIso, startAtIso) || other.startAtIso == startAtIso)&&(identical(other.endAtIso, endAtIso) || other.endAtIso == endAtIso)&&(identical(other.isPast, isPast) || other.isPast == isPast));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,offsetMinutes,startAtIso,endAtIso,isPast);
}

@override
String toString() {
    return 'AvailabilitySlotMeta(offsetMinutes: $offsetMinutes, startAtIso: $startAtIso, endAtIso: $endAtIso, isPast: $isPast)';
}


}

/// @nodoc
abstract mixin class _$AvailabilitySlotMetaCopyWith<$Res> implements $AvailabilitySlotMetaCopyWith<$Res> {
  factory _$AvailabilitySlotMetaCopyWith(_AvailabilitySlotMeta value, $Res Function(_AvailabilitySlotMeta) _then) = __$AvailabilitySlotMetaCopyWithImpl;
@override @useResult
$Res call({
 int offsetMinutes, String startAtIso, String endAtIso, bool isPast
});




}
/// @nodoc
class __$AvailabilitySlotMetaCopyWithImpl<$Res>
    implements _$AvailabilitySlotMetaCopyWith<$Res> {
  __$AvailabilitySlotMetaCopyWithImpl(this._self, this._then);

  final _AvailabilitySlotMeta _self;
  final $Res Function(_AvailabilitySlotMeta) _then;

/// Create a copy of AvailabilitySlotMeta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offsetMinutes = null,Object? startAtIso = null,Object? endAtIso = null,Object? isPast = null,}) {
  return _then(_AvailabilitySlotMeta(
offsetMinutes: null == offsetMinutes ? _self.offsetMinutes : offsetMinutes // ignore: cast_nullable_to_non_nullable
as int,startAtIso: null == startAtIso ? _self.startAtIso : startAtIso // ignore: cast_nullable_to_non_nullable
as String,endAtIso: null == endAtIso ? _self.endAtIso : endAtIso // ignore: cast_nullable_to_non_nullable
as String,isPast: null == isPast ? _self.isPast : isPast // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PackageSlotRate {

 int get offsetMinutes; int get ratePerHourPaise; int get effectiveRatePerHourPaise; int get effectiveSlotPricePaise; int get resourceFactor; bool get isPeak;
/// Create a copy of PackageSlotRate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PackageSlotRateCopyWith<PackageSlotRate> get copyWith => _$PackageSlotRateCopyWithImpl<PackageSlotRate>(this as PackageSlotRate, _$identity);

  /// Serializes this PackageSlotRate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PackageSlotRate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PackageSlotRate&&(identical(other.offsetMinutes, _this.offsetMinutes) || other.offsetMinutes == _this.offsetMinutes)&&(identical(other.ratePerHourPaise, _this.ratePerHourPaise) || other.ratePerHourPaise == _this.ratePerHourPaise)&&(identical(other.effectiveRatePerHourPaise, _this.effectiveRatePerHourPaise) || other.effectiveRatePerHourPaise == _this.effectiveRatePerHourPaise)&&(identical(other.effectiveSlotPricePaise, _this.effectiveSlotPricePaise) || other.effectiveSlotPricePaise == _this.effectiveSlotPricePaise)&&(identical(other.resourceFactor, _this.resourceFactor) || other.resourceFactor == _this.resourceFactor)&&(identical(other.isPeak, _this.isPeak) || other.isPeak == _this.isPeak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PackageSlotRate;
  return Object.hash(runtimeType,_this.offsetMinutes,_this.ratePerHourPaise,_this.effectiveRatePerHourPaise,_this.effectiveSlotPricePaise,_this.resourceFactor,_this.isPeak);
}

@override
String toString() {
  final _this = this as PackageSlotRate;
  return 'PackageSlotRate(offsetMinutes: ${_this.offsetMinutes}, ratePerHourPaise: ${_this.ratePerHourPaise}, effectiveRatePerHourPaise: ${_this.effectiveRatePerHourPaise}, effectiveSlotPricePaise: ${_this.effectiveSlotPricePaise}, resourceFactor: ${_this.resourceFactor}, isPeak: ${_this.isPeak})';
}


}

/// @nodoc
abstract mixin class $PackageSlotRateCopyWith<$Res>  {
  factory $PackageSlotRateCopyWith(PackageSlotRate value, $Res Function(PackageSlotRate) _then) = _$PackageSlotRateCopyWithImpl;
@useResult
$Res call({
 int offsetMinutes, int ratePerHourPaise, int effectiveRatePerHourPaise, int effectiveSlotPricePaise, int resourceFactor, bool isPeak
});




}
/// @nodoc
class _$PackageSlotRateCopyWithImpl<$Res>
    implements $PackageSlotRateCopyWith<$Res> {
  _$PackageSlotRateCopyWithImpl(this._self, this._then);

  final PackageSlotRate _self;
  final $Res Function(PackageSlotRate) _then;

/// Create a copy of PackageSlotRate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offsetMinutes = null,Object? ratePerHourPaise = null,Object? effectiveRatePerHourPaise = null,Object? effectiveSlotPricePaise = null,Object? resourceFactor = null,Object? isPeak = null,}) {
  return _then(PackageSlotRate(
offsetMinutes: null == offsetMinutes ? _self.offsetMinutes : offsetMinutes // ignore: cast_nullable_to_non_nullable
as int,ratePerHourPaise: null == ratePerHourPaise ? _self.ratePerHourPaise : ratePerHourPaise // ignore: cast_nullable_to_non_nullable
as int,effectiveRatePerHourPaise: null == effectiveRatePerHourPaise ? _self.effectiveRatePerHourPaise : effectiveRatePerHourPaise // ignore: cast_nullable_to_non_nullable
as int,effectiveSlotPricePaise: null == effectiveSlotPricePaise ? _self.effectiveSlotPricePaise : effectiveSlotPricePaise // ignore: cast_nullable_to_non_nullable
as int,resourceFactor: null == resourceFactor ? _self.resourceFactor : resourceFactor // ignore: cast_nullable_to_non_nullable
as int,isPeak: null == isPeak ? _self.isPeak : isPeak // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PackageSlotRate].
extension PackageSlotRatePatterns on PackageSlotRate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PackageSlotRate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PackageSlotRate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PackageSlotRate value)  $default,){
final _that = this;
switch (_that) {
case _PackageSlotRate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PackageSlotRate value)?  $default,){
final _that = this;
switch (_that) {
case _PackageSlotRate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int offsetMinutes,  int ratePerHourPaise,  int effectiveRatePerHourPaise,  int effectiveSlotPricePaise,  int resourceFactor,  bool isPeak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PackageSlotRate() when $default != null:
return $default(_that.offsetMinutes,_that.ratePerHourPaise,_that.effectiveRatePerHourPaise,_that.effectiveSlotPricePaise,_that.resourceFactor,_that.isPeak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int offsetMinutes,  int ratePerHourPaise,  int effectiveRatePerHourPaise,  int effectiveSlotPricePaise,  int resourceFactor,  bool isPeak)  $default,) {final _that = this;
switch (_that) {
case _PackageSlotRate():
return $default(_that.offsetMinutes,_that.ratePerHourPaise,_that.effectiveRatePerHourPaise,_that.effectiveSlotPricePaise,_that.resourceFactor,_that.isPeak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int offsetMinutes,  int ratePerHourPaise,  int effectiveRatePerHourPaise,  int effectiveSlotPricePaise,  int resourceFactor,  bool isPeak)?  $default,) {final _that = this;
switch (_that) {
case _PackageSlotRate() when $default != null:
return $default(_that.offsetMinutes,_that.ratePerHourPaise,_that.effectiveRatePerHourPaise,_that.effectiveSlotPricePaise,_that.resourceFactor,_that.isPeak);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PackageSlotRate implements PackageSlotRate {
  const _PackageSlotRate({required this.offsetMinutes, this.ratePerHourPaise = 0, this.effectiveRatePerHourPaise = 0, this.effectiveSlotPricePaise = 0, this.resourceFactor = 1, this.isPeak = false});
  factory _PackageSlotRate.fromJson(Map<String, dynamic> json) => _$PackageSlotRateFromJson(json);

@override final  int offsetMinutes;
@override@JsonKey() final  int ratePerHourPaise;
@override@JsonKey() final  int effectiveRatePerHourPaise;
@override@JsonKey() final  int effectiveSlotPricePaise;
@override@JsonKey() final  int resourceFactor;
@override@JsonKey() final  bool isPeak;

/// Create a copy of PackageSlotRate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PackageSlotRateCopyWith<_PackageSlotRate> get copyWith => __$PackageSlotRateCopyWithImpl<_PackageSlotRate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PackageSlotRateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PackageSlotRate&&(identical(other.offsetMinutes, offsetMinutes) || other.offsetMinutes == offsetMinutes)&&(identical(other.ratePerHourPaise, ratePerHourPaise) || other.ratePerHourPaise == ratePerHourPaise)&&(identical(other.effectiveRatePerHourPaise, effectiveRatePerHourPaise) || other.effectiveRatePerHourPaise == effectiveRatePerHourPaise)&&(identical(other.effectiveSlotPricePaise, effectiveSlotPricePaise) || other.effectiveSlotPricePaise == effectiveSlotPricePaise)&&(identical(other.resourceFactor, resourceFactor) || other.resourceFactor == resourceFactor)&&(identical(other.isPeak, isPeak) || other.isPeak == isPeak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,offsetMinutes,ratePerHourPaise,effectiveRatePerHourPaise,effectiveSlotPricePaise,resourceFactor,isPeak);
}

@override
String toString() {
    return 'PackageSlotRate(offsetMinutes: $offsetMinutes, ratePerHourPaise: $ratePerHourPaise, effectiveRatePerHourPaise: $effectiveRatePerHourPaise, effectiveSlotPricePaise: $effectiveSlotPricePaise, resourceFactor: $resourceFactor, isPeak: $isPeak)';
}


}

/// @nodoc
abstract mixin class _$PackageSlotRateCopyWith<$Res> implements $PackageSlotRateCopyWith<$Res> {
  factory _$PackageSlotRateCopyWith(_PackageSlotRate value, $Res Function(_PackageSlotRate) _then) = __$PackageSlotRateCopyWithImpl;
@override @useResult
$Res call({
 int offsetMinutes, int ratePerHourPaise, int effectiveRatePerHourPaise, int effectiveSlotPricePaise, int resourceFactor, bool isPeak
});




}
/// @nodoc
class __$PackageSlotRateCopyWithImpl<$Res>
    implements _$PackageSlotRateCopyWith<$Res> {
  __$PackageSlotRateCopyWithImpl(this._self, this._then);

  final _PackageSlotRate _self;
  final $Res Function(_PackageSlotRate) _then;

/// Create a copy of PackageSlotRate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offsetMinutes = null,Object? ratePerHourPaise = null,Object? effectiveRatePerHourPaise = null,Object? effectiveSlotPricePaise = null,Object? resourceFactor = null,Object? isPeak = null,}) {
  return _then(_PackageSlotRate(
offsetMinutes: null == offsetMinutes ? _self.offsetMinutes : offsetMinutes // ignore: cast_nullable_to_non_nullable
as int,ratePerHourPaise: null == ratePerHourPaise ? _self.ratePerHourPaise : ratePerHourPaise // ignore: cast_nullable_to_non_nullable
as int,effectiveRatePerHourPaise: null == effectiveRatePerHourPaise ? _self.effectiveRatePerHourPaise : effectiveRatePerHourPaise // ignore: cast_nullable_to_non_nullable
as int,effectiveSlotPricePaise: null == effectiveSlotPricePaise ? _self.effectiveSlotPricePaise : effectiveSlotPricePaise // ignore: cast_nullable_to_non_nullable
as int,resourceFactor: null == resourceFactor ? _self.resourceFactor : resourceFactor // ignore: cast_nullable_to_non_nullable
as int,isPeak: null == isPeak ? _self.isPeak : isPeak // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PackageAvailability {

 String get id; String get code; String get name; bool get isWholeVenue; List<String> get resourceIds; List<String> get slotStatuses; List<PackageSlotRate> get slotRates;
/// Create a copy of PackageAvailability
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PackageAvailabilityCopyWith<PackageAvailability> get copyWith => _$PackageAvailabilityCopyWithImpl<PackageAvailability>(this as PackageAvailability, _$identity);

  /// Serializes this PackageAvailability to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PackageAvailability;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PackageAvailability&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.isWholeVenue, _this.isWholeVenue) || other.isWholeVenue == _this.isWholeVenue)&&const DeepCollectionEquality().equals(other.resourceIds, _this.resourceIds)&&const DeepCollectionEquality().equals(other.slotStatuses, _this.slotStatuses)&&const DeepCollectionEquality().equals(other.slotRates, _this.slotRates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PackageAvailability;
  return Object.hash(runtimeType,_this.id,_this.code,_this.name,_this.isWholeVenue,const DeepCollectionEquality().hash(_this.resourceIds),const DeepCollectionEquality().hash(_this.slotStatuses),const DeepCollectionEquality().hash(_this.slotRates));
}

@override
String toString() {
  final _this = this as PackageAvailability;
  return 'PackageAvailability(id: ${_this.id}, code: ${_this.code}, name: ${_this.name}, isWholeVenue: ${_this.isWholeVenue}, resourceIds: ${_this.resourceIds}, slotStatuses: ${_this.slotStatuses}, slotRates: ${_this.slotRates})';
}


}

/// @nodoc
abstract mixin class $PackageAvailabilityCopyWith<$Res>  {
  factory $PackageAvailabilityCopyWith(PackageAvailability value, $Res Function(PackageAvailability) _then) = _$PackageAvailabilityCopyWithImpl;
@useResult
$Res call({
 String id, String code, String name, bool isWholeVenue, List<String> resourceIds, List<String> slotStatuses, List<PackageSlotRate> slotRates
});




}
/// @nodoc
class _$PackageAvailabilityCopyWithImpl<$Res>
    implements $PackageAvailabilityCopyWith<$Res> {
  _$PackageAvailabilityCopyWithImpl(this._self, this._then);

  final PackageAvailability _self;
  final $Res Function(PackageAvailability) _then;

/// Create a copy of PackageAvailability
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? isWholeVenue = null,Object? resourceIds = null,Object? slotStatuses = null,Object? slotRates = null,}) {
  return _then(PackageAvailability(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isWholeVenue: null == isWholeVenue ? _self.isWholeVenue : isWholeVenue // ignore: cast_nullable_to_non_nullable
as bool,resourceIds: null == resourceIds ? _self.resourceIds : resourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,slotStatuses: null == slotStatuses ? _self.slotStatuses : slotStatuses // ignore: cast_nullable_to_non_nullable
as List<String>,slotRates: null == slotRates ? _self.slotRates : slotRates // ignore: cast_nullable_to_non_nullable
as List<PackageSlotRate>,
  ));
}

}


/// Adds pattern-matching-related methods to [PackageAvailability].
extension PackageAvailabilityPatterns on PackageAvailability {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PackageAvailability value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PackageAvailability() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PackageAvailability value)  $default,){
final _that = this;
switch (_that) {
case _PackageAvailability():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PackageAvailability value)?  $default,){
final _that = this;
switch (_that) {
case _PackageAvailability() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String name,  bool isWholeVenue,  List<String> resourceIds,  List<String> slotStatuses,  List<PackageSlotRate> slotRates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PackageAvailability() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.isWholeVenue,_that.resourceIds,_that.slotStatuses,_that.slotRates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String name,  bool isWholeVenue,  List<String> resourceIds,  List<String> slotStatuses,  List<PackageSlotRate> slotRates)  $default,) {final _that = this;
switch (_that) {
case _PackageAvailability():
return $default(_that.id,_that.code,_that.name,_that.isWholeVenue,_that.resourceIds,_that.slotStatuses,_that.slotRates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String name,  bool isWholeVenue,  List<String> resourceIds,  List<String> slotStatuses,  List<PackageSlotRate> slotRates)?  $default,) {final _that = this;
switch (_that) {
case _PackageAvailability() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.isWholeVenue,_that.resourceIds,_that.slotStatuses,_that.slotRates);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PackageAvailability implements PackageAvailability {
  const _PackageAvailability({required this.id, required this.code, required this.name, this.isWholeVenue = false,  List<String> resourceIds = const [],  List<String> slotStatuses = const [],  List<PackageSlotRate> slotRates = const []}): _resourceIds = resourceIds,_slotStatuses = slotStatuses,_slotRates = slotRates;
  factory _PackageAvailability.fromJson(Map<String, dynamic> json) => _$PackageAvailabilityFromJson(json);

@override final  String id;
@override final  String code;
@override final  String name;
@override@JsonKey() final  bool isWholeVenue;
 final  List<String> _resourceIds;
@override@JsonKey() List<String> get resourceIds {
  if (_resourceIds is EqualUnmodifiableListView) return _resourceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_resourceIds);
}

 final  List<String> _slotStatuses;
@override@JsonKey() List<String> get slotStatuses {
  if (_slotStatuses is EqualUnmodifiableListView) return _slotStatuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slotStatuses);
}

 final  List<PackageSlotRate> _slotRates;
@override@JsonKey() List<PackageSlotRate> get slotRates {
  if (_slotRates is EqualUnmodifiableListView) return _slotRates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slotRates);
}


/// Create a copy of PackageAvailability
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PackageAvailabilityCopyWith<_PackageAvailability> get copyWith => __$PackageAvailabilityCopyWithImpl<_PackageAvailability>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PackageAvailabilityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PackageAvailability&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.isWholeVenue, isWholeVenue) || other.isWholeVenue == isWholeVenue)&&const DeepCollectionEquality().equals(other.resourceIds, _resourceIds)&&const DeepCollectionEquality().equals(other.slotStatuses, _slotStatuses)&&const DeepCollectionEquality().equals(other.slotRates, _slotRates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,name,isWholeVenue,const DeepCollectionEquality().hash(_resourceIds),const DeepCollectionEquality().hash(_slotStatuses),const DeepCollectionEquality().hash(_slotRates));
}

@override
String toString() {
    return 'PackageAvailability(id: $id, code: $code, name: $name, isWholeVenue: $isWholeVenue, resourceIds: $resourceIds, slotStatuses: $slotStatuses, slotRates: $slotRates)';
}


}

/// @nodoc
abstract mixin class _$PackageAvailabilityCopyWith<$Res> implements $PackageAvailabilityCopyWith<$Res> {
  factory _$PackageAvailabilityCopyWith(_PackageAvailability value, $Res Function(_PackageAvailability) _then) = __$PackageAvailabilityCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String name, bool isWholeVenue, List<String> resourceIds, List<String> slotStatuses, List<PackageSlotRate> slotRates
});




}
/// @nodoc
class __$PackageAvailabilityCopyWithImpl<$Res>
    implements _$PackageAvailabilityCopyWith<$Res> {
  __$PackageAvailabilityCopyWithImpl(this._self, this._then);

  final _PackageAvailability _self;
  final $Res Function(_PackageAvailability) _then;

/// Create a copy of PackageAvailability
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? isWholeVenue = null,Object? resourceIds = null,Object? slotStatuses = null,Object? slotRates = null,}) {
  return _then(_PackageAvailability(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isWholeVenue: null == isWholeVenue ? _self.isWholeVenue : isWholeVenue // ignore: cast_nullable_to_non_nullable
as bool,resourceIds: null == resourceIds ? _self._resourceIds : resourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,slotStatuses: null == slotStatuses ? _self._slotStatuses : slotStatuses // ignore: cast_nullable_to_non_nullable
as List<String>,slotRates: null == slotRates ? _self._slotRates : slotRates // ignore: cast_nullable_to_non_nullable
as List<PackageSlotRate>,
  ));
}


}


/// @nodoc
mixin _$VenueAvailability {

 String get venueId; String get venueTimezone; String get businessDate; bool get isClosed; List<String> get bookableDates; List<AvailabilitySlotMeta> get slotsMeta; List<PackageAvailability> get packages;
/// Create a copy of VenueAvailability
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VenueAvailabilityCopyWith<VenueAvailability> get copyWith => _$VenueAvailabilityCopyWithImpl<VenueAvailability>(this as VenueAvailability, _$identity);

  /// Serializes this VenueAvailability to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VenueAvailability;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VenueAvailability&&(identical(other.venueId, _this.venueId) || other.venueId == _this.venueId)&&(identical(other.venueTimezone, _this.venueTimezone) || other.venueTimezone == _this.venueTimezone)&&(identical(other.businessDate, _this.businessDate) || other.businessDate == _this.businessDate)&&(identical(other.isClosed, _this.isClosed) || other.isClosed == _this.isClosed)&&const DeepCollectionEquality().equals(other.bookableDates, _this.bookableDates)&&const DeepCollectionEquality().equals(other.slotsMeta, _this.slotsMeta)&&const DeepCollectionEquality().equals(other.packages, _this.packages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VenueAvailability;
  return Object.hash(runtimeType,_this.venueId,_this.venueTimezone,_this.businessDate,_this.isClosed,const DeepCollectionEquality().hash(_this.bookableDates),const DeepCollectionEquality().hash(_this.slotsMeta),const DeepCollectionEquality().hash(_this.packages));
}

@override
String toString() {
  final _this = this as VenueAvailability;
  return 'VenueAvailability(venueId: ${_this.venueId}, venueTimezone: ${_this.venueTimezone}, businessDate: ${_this.businessDate}, isClosed: ${_this.isClosed}, bookableDates: ${_this.bookableDates}, slotsMeta: ${_this.slotsMeta}, packages: ${_this.packages})';
}


}

/// @nodoc
abstract mixin class $VenueAvailabilityCopyWith<$Res>  {
  factory $VenueAvailabilityCopyWith(VenueAvailability value, $Res Function(VenueAvailability) _then) = _$VenueAvailabilityCopyWithImpl;
@useResult
$Res call({
 String venueId, String venueTimezone, String businessDate, bool isClosed, List<String> bookableDates, List<AvailabilitySlotMeta> slotsMeta, List<PackageAvailability> packages
});




}
/// @nodoc
class _$VenueAvailabilityCopyWithImpl<$Res>
    implements $VenueAvailabilityCopyWith<$Res> {
  _$VenueAvailabilityCopyWithImpl(this._self, this._then);

  final VenueAvailability _self;
  final $Res Function(VenueAvailability) _then;

/// Create a copy of VenueAvailability
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? venueId = null,Object? venueTimezone = null,Object? businessDate = null,Object? isClosed = null,Object? bookableDates = null,Object? slotsMeta = null,Object? packages = null,}) {
  return _then(VenueAvailability(
venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,venueTimezone: null == venueTimezone ? _self.venueTimezone : venueTimezone // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,isClosed: null == isClosed ? _self.isClosed : isClosed // ignore: cast_nullable_to_non_nullable
as bool,bookableDates: null == bookableDates ? _self.bookableDates : bookableDates // ignore: cast_nullable_to_non_nullable
as List<String>,slotsMeta: null == slotsMeta ? _self.slotsMeta : slotsMeta // ignore: cast_nullable_to_non_nullable
as List<AvailabilitySlotMeta>,packages: null == packages ? _self.packages : packages // ignore: cast_nullable_to_non_nullable
as List<PackageAvailability>,
  ));
}

}


/// Adds pattern-matching-related methods to [VenueAvailability].
extension VenueAvailabilityPatterns on VenueAvailability {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VenueAvailability value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VenueAvailability() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VenueAvailability value)  $default,){
final _that = this;
switch (_that) {
case _VenueAvailability():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VenueAvailability value)?  $default,){
final _that = this;
switch (_that) {
case _VenueAvailability() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String venueId,  String venueTimezone,  String businessDate,  bool isClosed,  List<String> bookableDates,  List<AvailabilitySlotMeta> slotsMeta,  List<PackageAvailability> packages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VenueAvailability() when $default != null:
return $default(_that.venueId,_that.venueTimezone,_that.businessDate,_that.isClosed,_that.bookableDates,_that.slotsMeta,_that.packages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String venueId,  String venueTimezone,  String businessDate,  bool isClosed,  List<String> bookableDates,  List<AvailabilitySlotMeta> slotsMeta,  List<PackageAvailability> packages)  $default,) {final _that = this;
switch (_that) {
case _VenueAvailability():
return $default(_that.venueId,_that.venueTimezone,_that.businessDate,_that.isClosed,_that.bookableDates,_that.slotsMeta,_that.packages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String venueId,  String venueTimezone,  String businessDate,  bool isClosed,  List<String> bookableDates,  List<AvailabilitySlotMeta> slotsMeta,  List<PackageAvailability> packages)?  $default,) {final _that = this;
switch (_that) {
case _VenueAvailability() when $default != null:
return $default(_that.venueId,_that.venueTimezone,_that.businessDate,_that.isClosed,_that.bookableDates,_that.slotsMeta,_that.packages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VenueAvailability implements VenueAvailability {
  const _VenueAvailability({required this.venueId, this.venueTimezone = 'Asia/Kolkata', required this.businessDate, this.isClosed = false,  List<String> bookableDates = const [],  List<AvailabilitySlotMeta> slotsMeta = const [],  List<PackageAvailability> packages = const []}): _bookableDates = bookableDates,_slotsMeta = slotsMeta,_packages = packages;
  factory _VenueAvailability.fromJson(Map<String, dynamic> json) => _$VenueAvailabilityFromJson(json);

@override final  String venueId;
@override@JsonKey() final  String venueTimezone;
@override final  String businessDate;
@override@JsonKey() final  bool isClosed;
 final  List<String> _bookableDates;
@override@JsonKey() List<String> get bookableDates {
  if (_bookableDates is EqualUnmodifiableListView) return _bookableDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookableDates);
}

 final  List<AvailabilitySlotMeta> _slotsMeta;
@override@JsonKey() List<AvailabilitySlotMeta> get slotsMeta {
  if (_slotsMeta is EqualUnmodifiableListView) return _slotsMeta;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slotsMeta);
}

 final  List<PackageAvailability> _packages;
@override@JsonKey() List<PackageAvailability> get packages {
  if (_packages is EqualUnmodifiableListView) return _packages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_packages);
}


/// Create a copy of VenueAvailability
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VenueAvailabilityCopyWith<_VenueAvailability> get copyWith => __$VenueAvailabilityCopyWithImpl<_VenueAvailability>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VenueAvailabilityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VenueAvailability&&(identical(other.venueId, venueId) || other.venueId == venueId)&&(identical(other.venueTimezone, venueTimezone) || other.venueTimezone == venueTimezone)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.isClosed, isClosed) || other.isClosed == isClosed)&&const DeepCollectionEquality().equals(other.bookableDates, _bookableDates)&&const DeepCollectionEquality().equals(other.slotsMeta, _slotsMeta)&&const DeepCollectionEquality().equals(other.packages, _packages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,venueId,venueTimezone,businessDate,isClosed,const DeepCollectionEquality().hash(_bookableDates),const DeepCollectionEquality().hash(_slotsMeta),const DeepCollectionEquality().hash(_packages));
}

@override
String toString() {
    return 'VenueAvailability(venueId: $venueId, venueTimezone: $venueTimezone, businessDate: $businessDate, isClosed: $isClosed, bookableDates: $bookableDates, slotsMeta: $slotsMeta, packages: $packages)';
}


}

/// @nodoc
abstract mixin class _$VenueAvailabilityCopyWith<$Res> implements $VenueAvailabilityCopyWith<$Res> {
  factory _$VenueAvailabilityCopyWith(_VenueAvailability value, $Res Function(_VenueAvailability) _then) = __$VenueAvailabilityCopyWithImpl;
@override @useResult
$Res call({
 String venueId, String venueTimezone, String businessDate, bool isClosed, List<String> bookableDates, List<AvailabilitySlotMeta> slotsMeta, List<PackageAvailability> packages
});




}
/// @nodoc
class __$VenueAvailabilityCopyWithImpl<$Res>
    implements _$VenueAvailabilityCopyWith<$Res> {
  __$VenueAvailabilityCopyWithImpl(this._self, this._then);

  final _VenueAvailability _self;
  final $Res Function(_VenueAvailability) _then;

/// Create a copy of VenueAvailability
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? venueId = null,Object? venueTimezone = null,Object? businessDate = null,Object? isClosed = null,Object? bookableDates = null,Object? slotsMeta = null,Object? packages = null,}) {
  return _then(_VenueAvailability(
venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,venueTimezone: null == venueTimezone ? _self.venueTimezone : venueTimezone // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,isClosed: null == isClosed ? _self.isClosed : isClosed // ignore: cast_nullable_to_non_nullable
as bool,bookableDates: null == bookableDates ? _self._bookableDates : bookableDates // ignore: cast_nullable_to_non_nullable
as List<String>,slotsMeta: null == slotsMeta ? _self._slotsMeta : slotsMeta // ignore: cast_nullable_to_non_nullable
as List<AvailabilitySlotMeta>,packages: null == packages ? _self._packages : packages // ignore: cast_nullable_to_non_nullable
as List<PackageAvailability>,
  ));
}


}

// dart format on
