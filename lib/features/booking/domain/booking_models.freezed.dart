// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuoteBreakdownLine {

 String get label; int get offsetStartMinutes; int get offsetEndMinutes; int get ratePerHourPaise; int get amountPaise; bool get isPeak;
/// Create a copy of QuoteBreakdownLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteBreakdownLineCopyWith<QuoteBreakdownLine> get copyWith => _$QuoteBreakdownLineCopyWithImpl<QuoteBreakdownLine>(this as QuoteBreakdownLine, _$identity);

  /// Serializes this QuoteBreakdownLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuoteBreakdownLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuoteBreakdownLine&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.offsetStartMinutes, _this.offsetStartMinutes) || other.offsetStartMinutes == _this.offsetStartMinutes)&&(identical(other.offsetEndMinutes, _this.offsetEndMinutes) || other.offsetEndMinutes == _this.offsetEndMinutes)&&(identical(other.ratePerHourPaise, _this.ratePerHourPaise) || other.ratePerHourPaise == _this.ratePerHourPaise)&&(identical(other.amountPaise, _this.amountPaise) || other.amountPaise == _this.amountPaise)&&(identical(other.isPeak, _this.isPeak) || other.isPeak == _this.isPeak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuoteBreakdownLine;
  return Object.hash(runtimeType,_this.label,_this.offsetStartMinutes,_this.offsetEndMinutes,_this.ratePerHourPaise,_this.amountPaise,_this.isPeak);
}

@override
String toString() {
  final _this = this as QuoteBreakdownLine;
  return 'QuoteBreakdownLine(label: ${_this.label}, offsetStartMinutes: ${_this.offsetStartMinutes}, offsetEndMinutes: ${_this.offsetEndMinutes}, ratePerHourPaise: ${_this.ratePerHourPaise}, amountPaise: ${_this.amountPaise}, isPeak: ${_this.isPeak})';
}


}

/// @nodoc
abstract mixin class $QuoteBreakdownLineCopyWith<$Res>  {
  factory $QuoteBreakdownLineCopyWith(QuoteBreakdownLine value, $Res Function(QuoteBreakdownLine) _then) = _$QuoteBreakdownLineCopyWithImpl;
@useResult
$Res call({
 String label, int offsetStartMinutes, int offsetEndMinutes, int ratePerHourPaise, int amountPaise, bool isPeak
});




}
/// @nodoc
class _$QuoteBreakdownLineCopyWithImpl<$Res>
    implements $QuoteBreakdownLineCopyWith<$Res> {
  _$QuoteBreakdownLineCopyWithImpl(this._self, this._then);

  final QuoteBreakdownLine _self;
  final $Res Function(QuoteBreakdownLine) _then;

/// Create a copy of QuoteBreakdownLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? offsetStartMinutes = null,Object? offsetEndMinutes = null,Object? ratePerHourPaise = null,Object? amountPaise = null,Object? isPeak = null,}) {
  return _then(QuoteBreakdownLine(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,offsetStartMinutes: null == offsetStartMinutes ? _self.offsetStartMinutes : offsetStartMinutes // ignore: cast_nullable_to_non_nullable
as int,offsetEndMinutes: null == offsetEndMinutes ? _self.offsetEndMinutes : offsetEndMinutes // ignore: cast_nullable_to_non_nullable
as int,ratePerHourPaise: null == ratePerHourPaise ? _self.ratePerHourPaise : ratePerHourPaise // ignore: cast_nullable_to_non_nullable
as int,amountPaise: null == amountPaise ? _self.amountPaise : amountPaise // ignore: cast_nullable_to_non_nullable
as int,isPeak: null == isPeak ? _self.isPeak : isPeak // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuoteBreakdownLine].
extension QuoteBreakdownLinePatterns on QuoteBreakdownLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuoteBreakdownLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuoteBreakdownLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuoteBreakdownLine value)  $default,){
final _that = this;
switch (_that) {
case _QuoteBreakdownLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuoteBreakdownLine value)?  $default,){
final _that = this;
switch (_that) {
case _QuoteBreakdownLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  int offsetStartMinutes,  int offsetEndMinutes,  int ratePerHourPaise,  int amountPaise,  bool isPeak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuoteBreakdownLine() when $default != null:
return $default(_that.label,_that.offsetStartMinutes,_that.offsetEndMinutes,_that.ratePerHourPaise,_that.amountPaise,_that.isPeak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  int offsetStartMinutes,  int offsetEndMinutes,  int ratePerHourPaise,  int amountPaise,  bool isPeak)  $default,) {final _that = this;
switch (_that) {
case _QuoteBreakdownLine():
return $default(_that.label,_that.offsetStartMinutes,_that.offsetEndMinutes,_that.ratePerHourPaise,_that.amountPaise,_that.isPeak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  int offsetStartMinutes,  int offsetEndMinutes,  int ratePerHourPaise,  int amountPaise,  bool isPeak)?  $default,) {final _that = this;
switch (_that) {
case _QuoteBreakdownLine() when $default != null:
return $default(_that.label,_that.offsetStartMinutes,_that.offsetEndMinutes,_that.ratePerHourPaise,_that.amountPaise,_that.isPeak);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuoteBreakdownLine implements QuoteBreakdownLine {
  const _QuoteBreakdownLine({this.label = '', this.offsetStartMinutes = 0, this.offsetEndMinutes = 0, this.ratePerHourPaise = 0, this.amountPaise = 0, this.isPeak = false});
  factory _QuoteBreakdownLine.fromJson(Map<String, dynamic> json) => _$QuoteBreakdownLineFromJson(json);

@override@JsonKey() final  String label;
@override@JsonKey() final  int offsetStartMinutes;
@override@JsonKey() final  int offsetEndMinutes;
@override@JsonKey() final  int ratePerHourPaise;
@override@JsonKey() final  int amountPaise;
@override@JsonKey() final  bool isPeak;

/// Create a copy of QuoteBreakdownLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteBreakdownLineCopyWith<_QuoteBreakdownLine> get copyWith => __$QuoteBreakdownLineCopyWithImpl<_QuoteBreakdownLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteBreakdownLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuoteBreakdownLine&&(identical(other.label, label) || other.label == label)&&(identical(other.offsetStartMinutes, offsetStartMinutes) || other.offsetStartMinutes == offsetStartMinutes)&&(identical(other.offsetEndMinutes, offsetEndMinutes) || other.offsetEndMinutes == offsetEndMinutes)&&(identical(other.ratePerHourPaise, ratePerHourPaise) || other.ratePerHourPaise == ratePerHourPaise)&&(identical(other.amountPaise, amountPaise) || other.amountPaise == amountPaise)&&(identical(other.isPeak, isPeak) || other.isPeak == isPeak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,offsetStartMinutes,offsetEndMinutes,ratePerHourPaise,amountPaise,isPeak);
}

@override
String toString() {
    return 'QuoteBreakdownLine(label: $label, offsetStartMinutes: $offsetStartMinutes, offsetEndMinutes: $offsetEndMinutes, ratePerHourPaise: $ratePerHourPaise, amountPaise: $amountPaise, isPeak: $isPeak)';
}


}

/// @nodoc
abstract mixin class _$QuoteBreakdownLineCopyWith<$Res> implements $QuoteBreakdownLineCopyWith<$Res> {
  factory _$QuoteBreakdownLineCopyWith(_QuoteBreakdownLine value, $Res Function(_QuoteBreakdownLine) _then) = __$QuoteBreakdownLineCopyWithImpl;
@override @useResult
$Res call({
 String label, int offsetStartMinutes, int offsetEndMinutes, int ratePerHourPaise, int amountPaise, bool isPeak
});




}
/// @nodoc
class __$QuoteBreakdownLineCopyWithImpl<$Res>
    implements _$QuoteBreakdownLineCopyWith<$Res> {
  __$QuoteBreakdownLineCopyWithImpl(this._self, this._then);

  final _QuoteBreakdownLine _self;
  final $Res Function(_QuoteBreakdownLine) _then;

/// Create a copy of QuoteBreakdownLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? offsetStartMinutes = null,Object? offsetEndMinutes = null,Object? ratePerHourPaise = null,Object? amountPaise = null,Object? isPeak = null,}) {
  return _then(_QuoteBreakdownLine(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,offsetStartMinutes: null == offsetStartMinutes ? _self.offsetStartMinutes : offsetStartMinutes // ignore: cast_nullable_to_non_nullable
as int,offsetEndMinutes: null == offsetEndMinutes ? _self.offsetEndMinutes : offsetEndMinutes // ignore: cast_nullable_to_non_nullable
as int,ratePerHourPaise: null == ratePerHourPaise ? _self.ratePerHourPaise : ratePerHourPaise // ignore: cast_nullable_to_non_nullable
as int,amountPaise: null == amountPaise ? _self.amountPaise : amountPaise // ignore: cast_nullable_to_non_nullable
as int,isPeak: null == isPeak ? _self.isPeak : isPeak // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MarketplaceQuote {

 String get venueId; String get packageId; String get dayType; int get durationMinutes; int get subtotalPaise; int get discountPaise; int get totalPaise; String get reservationFeeMode; int get suggestedReservationFeePaise; int get remainingPayableIfFeePaidPaise; List<QuoteBreakdownLine> get breakdown;
/// Create a copy of MarketplaceQuote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketplaceQuoteCopyWith<MarketplaceQuote> get copyWith => _$MarketplaceQuoteCopyWithImpl<MarketplaceQuote>(this as MarketplaceQuote, _$identity);

  /// Serializes this MarketplaceQuote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarketplaceQuote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketplaceQuote&&(identical(other.venueId, _this.venueId) || other.venueId == _this.venueId)&&(identical(other.packageId, _this.packageId) || other.packageId == _this.packageId)&&(identical(other.dayType, _this.dayType) || other.dayType == _this.dayType)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.subtotalPaise, _this.subtotalPaise) || other.subtotalPaise == _this.subtotalPaise)&&(identical(other.discountPaise, _this.discountPaise) || other.discountPaise == _this.discountPaise)&&(identical(other.totalPaise, _this.totalPaise) || other.totalPaise == _this.totalPaise)&&(identical(other.reservationFeeMode, _this.reservationFeeMode) || other.reservationFeeMode == _this.reservationFeeMode)&&(identical(other.suggestedReservationFeePaise, _this.suggestedReservationFeePaise) || other.suggestedReservationFeePaise == _this.suggestedReservationFeePaise)&&(identical(other.remainingPayableIfFeePaidPaise, _this.remainingPayableIfFeePaidPaise) || other.remainingPayableIfFeePaidPaise == _this.remainingPayableIfFeePaidPaise)&&const DeepCollectionEquality().equals(other.breakdown, _this.breakdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarketplaceQuote;
  return Object.hash(runtimeType,_this.venueId,_this.packageId,_this.dayType,_this.durationMinutes,_this.subtotalPaise,_this.discountPaise,_this.totalPaise,_this.reservationFeeMode,_this.suggestedReservationFeePaise,_this.remainingPayableIfFeePaidPaise,const DeepCollectionEquality().hash(_this.breakdown));
}

@override
String toString() {
  final _this = this as MarketplaceQuote;
  return 'MarketplaceQuote(venueId: ${_this.venueId}, packageId: ${_this.packageId}, dayType: ${_this.dayType}, durationMinutes: ${_this.durationMinutes}, subtotalPaise: ${_this.subtotalPaise}, discountPaise: ${_this.discountPaise}, totalPaise: ${_this.totalPaise}, reservationFeeMode: ${_this.reservationFeeMode}, suggestedReservationFeePaise: ${_this.suggestedReservationFeePaise}, remainingPayableIfFeePaidPaise: ${_this.remainingPayableIfFeePaidPaise}, breakdown: ${_this.breakdown})';
}


}

/// @nodoc
abstract mixin class $MarketplaceQuoteCopyWith<$Res>  {
  factory $MarketplaceQuoteCopyWith(MarketplaceQuote value, $Res Function(MarketplaceQuote) _then) = _$MarketplaceQuoteCopyWithImpl;
@useResult
$Res call({
 String venueId, String packageId, String dayType, int durationMinutes, int subtotalPaise, int discountPaise, int totalPaise, String reservationFeeMode, int suggestedReservationFeePaise, int remainingPayableIfFeePaidPaise, List<QuoteBreakdownLine> breakdown
});




}
/// @nodoc
class _$MarketplaceQuoteCopyWithImpl<$Res>
    implements $MarketplaceQuoteCopyWith<$Res> {
  _$MarketplaceQuoteCopyWithImpl(this._self, this._then);

  final MarketplaceQuote _self;
  final $Res Function(MarketplaceQuote) _then;

/// Create a copy of MarketplaceQuote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? venueId = null,Object? packageId = null,Object? dayType = null,Object? durationMinutes = null,Object? subtotalPaise = null,Object? discountPaise = null,Object? totalPaise = null,Object? reservationFeeMode = null,Object? suggestedReservationFeePaise = null,Object? remainingPayableIfFeePaidPaise = null,Object? breakdown = null,}) {
  return _then(MarketplaceQuote(
venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,packageId: null == packageId ? _self.packageId : packageId // ignore: cast_nullable_to_non_nullable
as String,dayType: null == dayType ? _self.dayType : dayType // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,subtotalPaise: null == subtotalPaise ? _self.subtotalPaise : subtotalPaise // ignore: cast_nullable_to_non_nullable
as int,discountPaise: null == discountPaise ? _self.discountPaise : discountPaise // ignore: cast_nullable_to_non_nullable
as int,totalPaise: null == totalPaise ? _self.totalPaise : totalPaise // ignore: cast_nullable_to_non_nullable
as int,reservationFeeMode: null == reservationFeeMode ? _self.reservationFeeMode : reservationFeeMode // ignore: cast_nullable_to_non_nullable
as String,suggestedReservationFeePaise: null == suggestedReservationFeePaise ? _self.suggestedReservationFeePaise : suggestedReservationFeePaise // ignore: cast_nullable_to_non_nullable
as int,remainingPayableIfFeePaidPaise: null == remainingPayableIfFeePaidPaise ? _self.remainingPayableIfFeePaidPaise : remainingPayableIfFeePaidPaise // ignore: cast_nullable_to_non_nullable
as int,breakdown: null == breakdown ? _self.breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as List<QuoteBreakdownLine>,
  ));
}

}


/// Adds pattern-matching-related methods to [MarketplaceQuote].
extension MarketplaceQuotePatterns on MarketplaceQuote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarketplaceQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarketplaceQuote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarketplaceQuote value)  $default,){
final _that = this;
switch (_that) {
case _MarketplaceQuote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarketplaceQuote value)?  $default,){
final _that = this;
switch (_that) {
case _MarketplaceQuote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String venueId,  String packageId,  String dayType,  int durationMinutes,  int subtotalPaise,  int discountPaise,  int totalPaise,  String reservationFeeMode,  int suggestedReservationFeePaise,  int remainingPayableIfFeePaidPaise,  List<QuoteBreakdownLine> breakdown)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarketplaceQuote() when $default != null:
return $default(_that.venueId,_that.packageId,_that.dayType,_that.durationMinutes,_that.subtotalPaise,_that.discountPaise,_that.totalPaise,_that.reservationFeeMode,_that.suggestedReservationFeePaise,_that.remainingPayableIfFeePaidPaise,_that.breakdown);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String venueId,  String packageId,  String dayType,  int durationMinutes,  int subtotalPaise,  int discountPaise,  int totalPaise,  String reservationFeeMode,  int suggestedReservationFeePaise,  int remainingPayableIfFeePaidPaise,  List<QuoteBreakdownLine> breakdown)  $default,) {final _that = this;
switch (_that) {
case _MarketplaceQuote():
return $default(_that.venueId,_that.packageId,_that.dayType,_that.durationMinutes,_that.subtotalPaise,_that.discountPaise,_that.totalPaise,_that.reservationFeeMode,_that.suggestedReservationFeePaise,_that.remainingPayableIfFeePaidPaise,_that.breakdown);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String venueId,  String packageId,  String dayType,  int durationMinutes,  int subtotalPaise,  int discountPaise,  int totalPaise,  String reservationFeeMode,  int suggestedReservationFeePaise,  int remainingPayableIfFeePaidPaise,  List<QuoteBreakdownLine> breakdown)?  $default,) {final _that = this;
switch (_that) {
case _MarketplaceQuote() when $default != null:
return $default(_that.venueId,_that.packageId,_that.dayType,_that.durationMinutes,_that.subtotalPaise,_that.discountPaise,_that.totalPaise,_that.reservationFeeMode,_that.suggestedReservationFeePaise,_that.remainingPayableIfFeePaidPaise,_that.breakdown);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarketplaceQuote implements MarketplaceQuote {
  const _MarketplaceQuote({required this.venueId, required this.packageId, required this.dayType, required this.durationMinutes, required this.subtotalPaise, required this.discountPaise, required this.totalPaise, required this.reservationFeeMode, required this.suggestedReservationFeePaise, required this.remainingPayableIfFeePaidPaise,  List<QuoteBreakdownLine> breakdown = const []}): _breakdown = breakdown;
  factory _MarketplaceQuote.fromJson(Map<String, dynamic> json) => _$MarketplaceQuoteFromJson(json);

@override final  String venueId;
@override final  String packageId;
@override final  String dayType;
@override final  int durationMinutes;
@override final  int subtotalPaise;
@override final  int discountPaise;
@override final  int totalPaise;
@override final  String reservationFeeMode;
@override final  int suggestedReservationFeePaise;
@override final  int remainingPayableIfFeePaidPaise;
 final  List<QuoteBreakdownLine> _breakdown;
@override@JsonKey() List<QuoteBreakdownLine> get breakdown {
  if (_breakdown is EqualUnmodifiableListView) return _breakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_breakdown);
}


/// Create a copy of MarketplaceQuote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarketplaceQuoteCopyWith<_MarketplaceQuote> get copyWith => __$MarketplaceQuoteCopyWithImpl<_MarketplaceQuote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarketplaceQuoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarketplaceQuote&&(identical(other.venueId, venueId) || other.venueId == venueId)&&(identical(other.packageId, packageId) || other.packageId == packageId)&&(identical(other.dayType, dayType) || other.dayType == dayType)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.subtotalPaise, subtotalPaise) || other.subtotalPaise == subtotalPaise)&&(identical(other.discountPaise, discountPaise) || other.discountPaise == discountPaise)&&(identical(other.totalPaise, totalPaise) || other.totalPaise == totalPaise)&&(identical(other.reservationFeeMode, reservationFeeMode) || other.reservationFeeMode == reservationFeeMode)&&(identical(other.suggestedReservationFeePaise, suggestedReservationFeePaise) || other.suggestedReservationFeePaise == suggestedReservationFeePaise)&&(identical(other.remainingPayableIfFeePaidPaise, remainingPayableIfFeePaidPaise) || other.remainingPayableIfFeePaidPaise == remainingPayableIfFeePaidPaise)&&const DeepCollectionEquality().equals(other.breakdown, _breakdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,venueId,packageId,dayType,durationMinutes,subtotalPaise,discountPaise,totalPaise,reservationFeeMode,suggestedReservationFeePaise,remainingPayableIfFeePaidPaise,const DeepCollectionEquality().hash(_breakdown));
}

@override
String toString() {
    return 'MarketplaceQuote(venueId: $venueId, packageId: $packageId, dayType: $dayType, durationMinutes: $durationMinutes, subtotalPaise: $subtotalPaise, discountPaise: $discountPaise, totalPaise: $totalPaise, reservationFeeMode: $reservationFeeMode, suggestedReservationFeePaise: $suggestedReservationFeePaise, remainingPayableIfFeePaidPaise: $remainingPayableIfFeePaidPaise, breakdown: $breakdown)';
}


}

/// @nodoc
abstract mixin class _$MarketplaceQuoteCopyWith<$Res> implements $MarketplaceQuoteCopyWith<$Res> {
  factory _$MarketplaceQuoteCopyWith(_MarketplaceQuote value, $Res Function(_MarketplaceQuote) _then) = __$MarketplaceQuoteCopyWithImpl;
@override @useResult
$Res call({
 String venueId, String packageId, String dayType, int durationMinutes, int subtotalPaise, int discountPaise, int totalPaise, String reservationFeeMode, int suggestedReservationFeePaise, int remainingPayableIfFeePaidPaise, List<QuoteBreakdownLine> breakdown
});




}
/// @nodoc
class __$MarketplaceQuoteCopyWithImpl<$Res>
    implements _$MarketplaceQuoteCopyWith<$Res> {
  __$MarketplaceQuoteCopyWithImpl(this._self, this._then);

  final _MarketplaceQuote _self;
  final $Res Function(_MarketplaceQuote) _then;

/// Create a copy of MarketplaceQuote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? venueId = null,Object? packageId = null,Object? dayType = null,Object? durationMinutes = null,Object? subtotalPaise = null,Object? discountPaise = null,Object? totalPaise = null,Object? reservationFeeMode = null,Object? suggestedReservationFeePaise = null,Object? remainingPayableIfFeePaidPaise = null,Object? breakdown = null,}) {
  return _then(_MarketplaceQuote(
venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,packageId: null == packageId ? _self.packageId : packageId // ignore: cast_nullable_to_non_nullable
as String,dayType: null == dayType ? _self.dayType : dayType // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,subtotalPaise: null == subtotalPaise ? _self.subtotalPaise : subtotalPaise // ignore: cast_nullable_to_non_nullable
as int,discountPaise: null == discountPaise ? _self.discountPaise : discountPaise // ignore: cast_nullable_to_non_nullable
as int,totalPaise: null == totalPaise ? _self.totalPaise : totalPaise // ignore: cast_nullable_to_non_nullable
as int,reservationFeeMode: null == reservationFeeMode ? _self.reservationFeeMode : reservationFeeMode // ignore: cast_nullable_to_non_nullable
as String,suggestedReservationFeePaise: null == suggestedReservationFeePaise ? _self.suggestedReservationFeePaise : suggestedReservationFeePaise // ignore: cast_nullable_to_non_nullable
as int,remainingPayableIfFeePaidPaise: null == remainingPayableIfFeePaidPaise ? _self.remainingPayableIfFeePaidPaise : remainingPayableIfFeePaidPaise // ignore: cast_nullable_to_non_nullable
as int,breakdown: null == breakdown ? _self._breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as List<QuoteBreakdownLine>,
  ));
}


}


/// @nodoc
mixin _$MarketplaceBooking {

 String get id; String get bookingCode; String get venueId; String get venueName; String get venueSlug; String get packageId; String get venueTimezone; String get businessDate; DateTime get startAt; DateTime get endAt; int get durationMinutes; BookingStatus get status; DateTime? get approvalDeadlineAt; DateTime? get checkoutExpiresAt; int get totalPaise; String get reservationFeeMode; String get reservationFeeStatus; int get reservationFeePaise; int get remainingDuePaise; int? get actualCollectedPaise; String get collectionStatus; String? get varianceReason; String get disputeStatus; String? get rejectedReason; String? get cancelledReason; String? get qrPayload;
/// Create a copy of MarketplaceBooking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketplaceBookingCopyWith<MarketplaceBooking> get copyWith => _$MarketplaceBookingCopyWithImpl<MarketplaceBooking>(this as MarketplaceBooking, _$identity);

  /// Serializes this MarketplaceBooking to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarketplaceBooking;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketplaceBooking&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.bookingCode, _this.bookingCode) || other.bookingCode == _this.bookingCode)&&(identical(other.venueId, _this.venueId) || other.venueId == _this.venueId)&&(identical(other.venueName, _this.venueName) || other.venueName == _this.venueName)&&(identical(other.venueSlug, _this.venueSlug) || other.venueSlug == _this.venueSlug)&&(identical(other.packageId, _this.packageId) || other.packageId == _this.packageId)&&(identical(other.venueTimezone, _this.venueTimezone) || other.venueTimezone == _this.venueTimezone)&&(identical(other.businessDate, _this.businessDate) || other.businessDate == _this.businessDate)&&(identical(other.startAt, _this.startAt) || other.startAt == _this.startAt)&&(identical(other.endAt, _this.endAt) || other.endAt == _this.endAt)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.approvalDeadlineAt, _this.approvalDeadlineAt) || other.approvalDeadlineAt == _this.approvalDeadlineAt)&&(identical(other.checkoutExpiresAt, _this.checkoutExpiresAt) || other.checkoutExpiresAt == _this.checkoutExpiresAt)&&(identical(other.totalPaise, _this.totalPaise) || other.totalPaise == _this.totalPaise)&&(identical(other.reservationFeeMode, _this.reservationFeeMode) || other.reservationFeeMode == _this.reservationFeeMode)&&(identical(other.reservationFeeStatus, _this.reservationFeeStatus) || other.reservationFeeStatus == _this.reservationFeeStatus)&&(identical(other.reservationFeePaise, _this.reservationFeePaise) || other.reservationFeePaise == _this.reservationFeePaise)&&(identical(other.remainingDuePaise, _this.remainingDuePaise) || other.remainingDuePaise == _this.remainingDuePaise)&&(identical(other.actualCollectedPaise, _this.actualCollectedPaise) || other.actualCollectedPaise == _this.actualCollectedPaise)&&(identical(other.collectionStatus, _this.collectionStatus) || other.collectionStatus == _this.collectionStatus)&&(identical(other.varianceReason, _this.varianceReason) || other.varianceReason == _this.varianceReason)&&(identical(other.disputeStatus, _this.disputeStatus) || other.disputeStatus == _this.disputeStatus)&&(identical(other.rejectedReason, _this.rejectedReason) || other.rejectedReason == _this.rejectedReason)&&(identical(other.cancelledReason, _this.cancelledReason) || other.cancelledReason == _this.cancelledReason)&&(identical(other.qrPayload, _this.qrPayload) || other.qrPayload == _this.qrPayload));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarketplaceBooking;
  return Object.hashAll([runtimeType,_this.id,_this.bookingCode,_this.venueId,_this.venueName,_this.venueSlug,_this.packageId,_this.venueTimezone,_this.businessDate,_this.startAt,_this.endAt,_this.durationMinutes,_this.status,_this.approvalDeadlineAt,_this.checkoutExpiresAt,_this.totalPaise,_this.reservationFeeMode,_this.reservationFeeStatus,_this.reservationFeePaise,_this.remainingDuePaise,_this.actualCollectedPaise,_this.collectionStatus,_this.varianceReason,_this.disputeStatus,_this.rejectedReason,_this.cancelledReason,_this.qrPayload]);
}

@override
String toString() {
  final _this = this as MarketplaceBooking;
  return 'MarketplaceBooking(id: ${_this.id}, bookingCode: ${_this.bookingCode}, venueId: ${_this.venueId}, venueName: ${_this.venueName}, venueSlug: ${_this.venueSlug}, packageId: ${_this.packageId}, venueTimezone: ${_this.venueTimezone}, businessDate: ${_this.businessDate}, startAt: ${_this.startAt}, endAt: ${_this.endAt}, durationMinutes: ${_this.durationMinutes}, status: ${_this.status}, approvalDeadlineAt: ${_this.approvalDeadlineAt}, checkoutExpiresAt: ${_this.checkoutExpiresAt}, totalPaise: ${_this.totalPaise}, reservationFeeMode: ${_this.reservationFeeMode}, reservationFeeStatus: ${_this.reservationFeeStatus}, reservationFeePaise: ${_this.reservationFeePaise}, remainingDuePaise: ${_this.remainingDuePaise}, actualCollectedPaise: ${_this.actualCollectedPaise}, collectionStatus: ${_this.collectionStatus}, varianceReason: ${_this.varianceReason}, disputeStatus: ${_this.disputeStatus}, rejectedReason: ${_this.rejectedReason}, cancelledReason: ${_this.cancelledReason}, qrPayload: ${_this.qrPayload})';
}


}

/// @nodoc
abstract mixin class $MarketplaceBookingCopyWith<$Res>  {
  factory $MarketplaceBookingCopyWith(MarketplaceBooking value, $Res Function(MarketplaceBooking) _then) = _$MarketplaceBookingCopyWithImpl;
@useResult
$Res call({
 String id, String bookingCode, String venueId, String venueName, String venueSlug, String packageId, String venueTimezone, String businessDate, DateTime startAt, DateTime endAt, int durationMinutes, BookingStatus status, DateTime? approvalDeadlineAt, DateTime? checkoutExpiresAt, int totalPaise, String reservationFeeMode, String reservationFeeStatus, int reservationFeePaise, int remainingDuePaise, int? actualCollectedPaise, String collectionStatus, String? varianceReason, String disputeStatus, String? rejectedReason, String? cancelledReason, String? qrPayload
});




}
/// @nodoc
class _$MarketplaceBookingCopyWithImpl<$Res>
    implements $MarketplaceBookingCopyWith<$Res> {
  _$MarketplaceBookingCopyWithImpl(this._self, this._then);

  final MarketplaceBooking _self;
  final $Res Function(MarketplaceBooking) _then;

/// Create a copy of MarketplaceBooking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingCode = null,Object? venueId = null,Object? venueName = null,Object? venueSlug = null,Object? packageId = null,Object? venueTimezone = null,Object? businessDate = null,Object? startAt = null,Object? endAt = null,Object? durationMinutes = null,Object? status = null,Object? approvalDeadlineAt = freezed,Object? checkoutExpiresAt = freezed,Object? totalPaise = null,Object? reservationFeeMode = null,Object? reservationFeeStatus = null,Object? reservationFeePaise = null,Object? remainingDuePaise = null,Object? actualCollectedPaise = freezed,Object? collectionStatus = null,Object? varianceReason = freezed,Object? disputeStatus = null,Object? rejectedReason = freezed,Object? cancelledReason = freezed,Object? qrPayload = freezed,}) {
  return _then(MarketplaceBooking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,venueName: null == venueName ? _self.venueName : venueName // ignore: cast_nullable_to_non_nullable
as String,venueSlug: null == venueSlug ? _self.venueSlug : venueSlug // ignore: cast_nullable_to_non_nullable
as String,packageId: null == packageId ? _self.packageId : packageId // ignore: cast_nullable_to_non_nullable
as String,venueTimezone: null == venueTimezone ? _self.venueTimezone : venueTimezone // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,approvalDeadlineAt: freezed == approvalDeadlineAt ? _self.approvalDeadlineAt : approvalDeadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkoutExpiresAt: freezed == checkoutExpiresAt ? _self.checkoutExpiresAt : checkoutExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,totalPaise: null == totalPaise ? _self.totalPaise : totalPaise // ignore: cast_nullable_to_non_nullable
as int,reservationFeeMode: null == reservationFeeMode ? _self.reservationFeeMode : reservationFeeMode // ignore: cast_nullable_to_non_nullable
as String,reservationFeeStatus: null == reservationFeeStatus ? _self.reservationFeeStatus : reservationFeeStatus // ignore: cast_nullable_to_non_nullable
as String,reservationFeePaise: null == reservationFeePaise ? _self.reservationFeePaise : reservationFeePaise // ignore: cast_nullable_to_non_nullable
as int,remainingDuePaise: null == remainingDuePaise ? _self.remainingDuePaise : remainingDuePaise // ignore: cast_nullable_to_non_nullable
as int,actualCollectedPaise: freezed == actualCollectedPaise ? _self.actualCollectedPaise : actualCollectedPaise // ignore: cast_nullable_to_non_nullable
as int?,collectionStatus: null == collectionStatus ? _self.collectionStatus : collectionStatus // ignore: cast_nullable_to_non_nullable
as String,varianceReason: freezed == varianceReason ? _self.varianceReason : varianceReason // ignore: cast_nullable_to_non_nullable
as String?,disputeStatus: null == disputeStatus ? _self.disputeStatus : disputeStatus // ignore: cast_nullable_to_non_nullable
as String,rejectedReason: freezed == rejectedReason ? _self.rejectedReason : rejectedReason // ignore: cast_nullable_to_non_nullable
as String?,cancelledReason: freezed == cancelledReason ? _self.cancelledReason : cancelledReason // ignore: cast_nullable_to_non_nullable
as String?,qrPayload: freezed == qrPayload ? _self.qrPayload : qrPayload // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MarketplaceBooking].
extension MarketplaceBookingPatterns on MarketplaceBooking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarketplaceBooking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarketplaceBooking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarketplaceBooking value)  $default,){
final _that = this;
switch (_that) {
case _MarketplaceBooking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarketplaceBooking value)?  $default,){
final _that = this;
switch (_that) {
case _MarketplaceBooking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String bookingCode,  String venueId,  String venueName,  String venueSlug,  String packageId,  String venueTimezone,  String businessDate,  DateTime startAt,  DateTime endAt,  int durationMinutes,  BookingStatus status,  DateTime? approvalDeadlineAt,  DateTime? checkoutExpiresAt,  int totalPaise,  String reservationFeeMode,  String reservationFeeStatus,  int reservationFeePaise,  int remainingDuePaise,  int? actualCollectedPaise,  String collectionStatus,  String? varianceReason,  String disputeStatus,  String? rejectedReason,  String? cancelledReason,  String? qrPayload)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarketplaceBooking() when $default != null:
return $default(_that.id,_that.bookingCode,_that.venueId,_that.venueName,_that.venueSlug,_that.packageId,_that.venueTimezone,_that.businessDate,_that.startAt,_that.endAt,_that.durationMinutes,_that.status,_that.approvalDeadlineAt,_that.checkoutExpiresAt,_that.totalPaise,_that.reservationFeeMode,_that.reservationFeeStatus,_that.reservationFeePaise,_that.remainingDuePaise,_that.actualCollectedPaise,_that.collectionStatus,_that.varianceReason,_that.disputeStatus,_that.rejectedReason,_that.cancelledReason,_that.qrPayload);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String bookingCode,  String venueId,  String venueName,  String venueSlug,  String packageId,  String venueTimezone,  String businessDate,  DateTime startAt,  DateTime endAt,  int durationMinutes,  BookingStatus status,  DateTime? approvalDeadlineAt,  DateTime? checkoutExpiresAt,  int totalPaise,  String reservationFeeMode,  String reservationFeeStatus,  int reservationFeePaise,  int remainingDuePaise,  int? actualCollectedPaise,  String collectionStatus,  String? varianceReason,  String disputeStatus,  String? rejectedReason,  String? cancelledReason,  String? qrPayload)  $default,) {final _that = this;
switch (_that) {
case _MarketplaceBooking():
return $default(_that.id,_that.bookingCode,_that.venueId,_that.venueName,_that.venueSlug,_that.packageId,_that.venueTimezone,_that.businessDate,_that.startAt,_that.endAt,_that.durationMinutes,_that.status,_that.approvalDeadlineAt,_that.checkoutExpiresAt,_that.totalPaise,_that.reservationFeeMode,_that.reservationFeeStatus,_that.reservationFeePaise,_that.remainingDuePaise,_that.actualCollectedPaise,_that.collectionStatus,_that.varianceReason,_that.disputeStatus,_that.rejectedReason,_that.cancelledReason,_that.qrPayload);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String bookingCode,  String venueId,  String venueName,  String venueSlug,  String packageId,  String venueTimezone,  String businessDate,  DateTime startAt,  DateTime endAt,  int durationMinutes,  BookingStatus status,  DateTime? approvalDeadlineAt,  DateTime? checkoutExpiresAt,  int totalPaise,  String reservationFeeMode,  String reservationFeeStatus,  int reservationFeePaise,  int remainingDuePaise,  int? actualCollectedPaise,  String collectionStatus,  String? varianceReason,  String disputeStatus,  String? rejectedReason,  String? cancelledReason,  String? qrPayload)?  $default,) {final _that = this;
switch (_that) {
case _MarketplaceBooking() when $default != null:
return $default(_that.id,_that.bookingCode,_that.venueId,_that.venueName,_that.venueSlug,_that.packageId,_that.venueTimezone,_that.businessDate,_that.startAt,_that.endAt,_that.durationMinutes,_that.status,_that.approvalDeadlineAt,_that.checkoutExpiresAt,_that.totalPaise,_that.reservationFeeMode,_that.reservationFeeStatus,_that.reservationFeePaise,_that.remainingDuePaise,_that.actualCollectedPaise,_that.collectionStatus,_that.varianceReason,_that.disputeStatus,_that.rejectedReason,_that.cancelledReason,_that.qrPayload);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarketplaceBooking implements MarketplaceBooking {
  const _MarketplaceBooking({required this.id, required this.bookingCode, required this.venueId, this.venueName = '', this.venueSlug = '', required this.packageId, this.venueTimezone = 'Asia/Kolkata', required this.businessDate, required this.startAt, required this.endAt, required this.durationMinutes, required this.status, this.approvalDeadlineAt, this.checkoutExpiresAt, this.totalPaise = 0, this.reservationFeeMode = 'NONE', this.reservationFeeStatus = 'NOT_REQUIRED', this.reservationFeePaise = 0, this.remainingDuePaise = 0, this.actualCollectedPaise, this.collectionStatus = 'DUE', this.varianceReason, this.disputeStatus = 'NONE', this.rejectedReason, this.cancelledReason, this.qrPayload});
  factory _MarketplaceBooking.fromJson(Map<String, dynamic> json) => _$MarketplaceBookingFromJson(json);

@override final  String id;
@override final  String bookingCode;
@override final  String venueId;
@override@JsonKey() final  String venueName;
@override@JsonKey() final  String venueSlug;
@override final  String packageId;
@override@JsonKey() final  String venueTimezone;
@override final  String businessDate;
@override final  DateTime startAt;
@override final  DateTime endAt;
@override final  int durationMinutes;
@override final  BookingStatus status;
@override final  DateTime? approvalDeadlineAt;
@override final  DateTime? checkoutExpiresAt;
@override@JsonKey() final  int totalPaise;
@override@JsonKey() final  String reservationFeeMode;
@override@JsonKey() final  String reservationFeeStatus;
@override@JsonKey() final  int reservationFeePaise;
@override@JsonKey() final  int remainingDuePaise;
@override final  int? actualCollectedPaise;
@override@JsonKey() final  String collectionStatus;
@override final  String? varianceReason;
@override@JsonKey() final  String disputeStatus;
@override final  String? rejectedReason;
@override final  String? cancelledReason;
@override final  String? qrPayload;

/// Create a copy of MarketplaceBooking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarketplaceBookingCopyWith<_MarketplaceBooking> get copyWith => __$MarketplaceBookingCopyWithImpl<_MarketplaceBooking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarketplaceBookingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarketplaceBooking&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.venueId, venueId) || other.venueId == venueId)&&(identical(other.venueName, venueName) || other.venueName == venueName)&&(identical(other.venueSlug, venueSlug) || other.venueSlug == venueSlug)&&(identical(other.packageId, packageId) || other.packageId == packageId)&&(identical(other.venueTimezone, venueTimezone) || other.venueTimezone == venueTimezone)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.status, status) || other.status == status)&&(identical(other.approvalDeadlineAt, approvalDeadlineAt) || other.approvalDeadlineAt == approvalDeadlineAt)&&(identical(other.checkoutExpiresAt, checkoutExpiresAt) || other.checkoutExpiresAt == checkoutExpiresAt)&&(identical(other.totalPaise, totalPaise) || other.totalPaise == totalPaise)&&(identical(other.reservationFeeMode, reservationFeeMode) || other.reservationFeeMode == reservationFeeMode)&&(identical(other.reservationFeeStatus, reservationFeeStatus) || other.reservationFeeStatus == reservationFeeStatus)&&(identical(other.reservationFeePaise, reservationFeePaise) || other.reservationFeePaise == reservationFeePaise)&&(identical(other.remainingDuePaise, remainingDuePaise) || other.remainingDuePaise == remainingDuePaise)&&(identical(other.actualCollectedPaise, actualCollectedPaise) || other.actualCollectedPaise == actualCollectedPaise)&&(identical(other.collectionStatus, collectionStatus) || other.collectionStatus == collectionStatus)&&(identical(other.varianceReason, varianceReason) || other.varianceReason == varianceReason)&&(identical(other.disputeStatus, disputeStatus) || other.disputeStatus == disputeStatus)&&(identical(other.rejectedReason, rejectedReason) || other.rejectedReason == rejectedReason)&&(identical(other.cancelledReason, cancelledReason) || other.cancelledReason == cancelledReason)&&(identical(other.qrPayload, qrPayload) || other.qrPayload == qrPayload));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,bookingCode,venueId,venueName,venueSlug,packageId,venueTimezone,businessDate,startAt,endAt,durationMinutes,status,approvalDeadlineAt,checkoutExpiresAt,totalPaise,reservationFeeMode,reservationFeeStatus,reservationFeePaise,remainingDuePaise,actualCollectedPaise,collectionStatus,varianceReason,disputeStatus,rejectedReason,cancelledReason,qrPayload]);
}

@override
String toString() {
    return 'MarketplaceBooking(id: $id, bookingCode: $bookingCode, venueId: $venueId, venueName: $venueName, venueSlug: $venueSlug, packageId: $packageId, venueTimezone: $venueTimezone, businessDate: $businessDate, startAt: $startAt, endAt: $endAt, durationMinutes: $durationMinutes, status: $status, approvalDeadlineAt: $approvalDeadlineAt, checkoutExpiresAt: $checkoutExpiresAt, totalPaise: $totalPaise, reservationFeeMode: $reservationFeeMode, reservationFeeStatus: $reservationFeeStatus, reservationFeePaise: $reservationFeePaise, remainingDuePaise: $remainingDuePaise, actualCollectedPaise: $actualCollectedPaise, collectionStatus: $collectionStatus, varianceReason: $varianceReason, disputeStatus: $disputeStatus, rejectedReason: $rejectedReason, cancelledReason: $cancelledReason, qrPayload: $qrPayload)';
}


}

/// @nodoc
abstract mixin class _$MarketplaceBookingCopyWith<$Res> implements $MarketplaceBookingCopyWith<$Res> {
  factory _$MarketplaceBookingCopyWith(_MarketplaceBooking value, $Res Function(_MarketplaceBooking) _then) = __$MarketplaceBookingCopyWithImpl;
@override @useResult
$Res call({
 String id, String bookingCode, String venueId, String venueName, String venueSlug, String packageId, String venueTimezone, String businessDate, DateTime startAt, DateTime endAt, int durationMinutes, BookingStatus status, DateTime? approvalDeadlineAt, DateTime? checkoutExpiresAt, int totalPaise, String reservationFeeMode, String reservationFeeStatus, int reservationFeePaise, int remainingDuePaise, int? actualCollectedPaise, String collectionStatus, String? varianceReason, String disputeStatus, String? rejectedReason, String? cancelledReason, String? qrPayload
});




}
/// @nodoc
class __$MarketplaceBookingCopyWithImpl<$Res>
    implements _$MarketplaceBookingCopyWith<$Res> {
  __$MarketplaceBookingCopyWithImpl(this._self, this._then);

  final _MarketplaceBooking _self;
  final $Res Function(_MarketplaceBooking) _then;

/// Create a copy of MarketplaceBooking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingCode = null,Object? venueId = null,Object? venueName = null,Object? venueSlug = null,Object? packageId = null,Object? venueTimezone = null,Object? businessDate = null,Object? startAt = null,Object? endAt = null,Object? durationMinutes = null,Object? status = null,Object? approvalDeadlineAt = freezed,Object? checkoutExpiresAt = freezed,Object? totalPaise = null,Object? reservationFeeMode = null,Object? reservationFeeStatus = null,Object? reservationFeePaise = null,Object? remainingDuePaise = null,Object? actualCollectedPaise = freezed,Object? collectionStatus = null,Object? varianceReason = freezed,Object? disputeStatus = null,Object? rejectedReason = freezed,Object? cancelledReason = freezed,Object? qrPayload = freezed,}) {
  return _then(_MarketplaceBooking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,venueName: null == venueName ? _self.venueName : venueName // ignore: cast_nullable_to_non_nullable
as String,venueSlug: null == venueSlug ? _self.venueSlug : venueSlug // ignore: cast_nullable_to_non_nullable
as String,packageId: null == packageId ? _self.packageId : packageId // ignore: cast_nullable_to_non_nullable
as String,venueTimezone: null == venueTimezone ? _self.venueTimezone : venueTimezone // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,approvalDeadlineAt: freezed == approvalDeadlineAt ? _self.approvalDeadlineAt : approvalDeadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkoutExpiresAt: freezed == checkoutExpiresAt ? _self.checkoutExpiresAt : checkoutExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,totalPaise: null == totalPaise ? _self.totalPaise : totalPaise // ignore: cast_nullable_to_non_nullable
as int,reservationFeeMode: null == reservationFeeMode ? _self.reservationFeeMode : reservationFeeMode // ignore: cast_nullable_to_non_nullable
as String,reservationFeeStatus: null == reservationFeeStatus ? _self.reservationFeeStatus : reservationFeeStatus // ignore: cast_nullable_to_non_nullable
as String,reservationFeePaise: null == reservationFeePaise ? _self.reservationFeePaise : reservationFeePaise // ignore: cast_nullable_to_non_nullable
as int,remainingDuePaise: null == remainingDuePaise ? _self.remainingDuePaise : remainingDuePaise // ignore: cast_nullable_to_non_nullable
as int,actualCollectedPaise: freezed == actualCollectedPaise ? _self.actualCollectedPaise : actualCollectedPaise // ignore: cast_nullable_to_non_nullable
as int?,collectionStatus: null == collectionStatus ? _self.collectionStatus : collectionStatus // ignore: cast_nullable_to_non_nullable
as String,varianceReason: freezed == varianceReason ? _self.varianceReason : varianceReason // ignore: cast_nullable_to_non_nullable
as String?,disputeStatus: null == disputeStatus ? _self.disputeStatus : disputeStatus // ignore: cast_nullable_to_non_nullable
as String,rejectedReason: freezed == rejectedReason ? _self.rejectedReason : rejectedReason // ignore: cast_nullable_to_non_nullable
as String?,cancelledReason: freezed == cancelledReason ? _self.cancelledReason : cancelledReason // ignore: cast_nullable_to_non_nullable
as String?,qrPayload: freezed == qrPayload ? _self.qrPayload : qrPayload // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DigitalReceipt {

 String get id; String get bookingId; String get bookingCode; int get totalPaise; int get reservationFeePaise; int get remainingDuePaise; int get actualCollectedPaise; String get collectionMethod; int get variancePaise; String? get varianceReason; String get customerAckStatus; DateTime get issuedAt;
/// Create a copy of DigitalReceipt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DigitalReceiptCopyWith<DigitalReceipt> get copyWith => _$DigitalReceiptCopyWithImpl<DigitalReceipt>(this as DigitalReceipt, _$identity);

  /// Serializes this DigitalReceipt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DigitalReceipt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DigitalReceipt&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.bookingId, _this.bookingId) || other.bookingId == _this.bookingId)&&(identical(other.bookingCode, _this.bookingCode) || other.bookingCode == _this.bookingCode)&&(identical(other.totalPaise, _this.totalPaise) || other.totalPaise == _this.totalPaise)&&(identical(other.reservationFeePaise, _this.reservationFeePaise) || other.reservationFeePaise == _this.reservationFeePaise)&&(identical(other.remainingDuePaise, _this.remainingDuePaise) || other.remainingDuePaise == _this.remainingDuePaise)&&(identical(other.actualCollectedPaise, _this.actualCollectedPaise) || other.actualCollectedPaise == _this.actualCollectedPaise)&&(identical(other.collectionMethod, _this.collectionMethod) || other.collectionMethod == _this.collectionMethod)&&(identical(other.variancePaise, _this.variancePaise) || other.variancePaise == _this.variancePaise)&&(identical(other.varianceReason, _this.varianceReason) || other.varianceReason == _this.varianceReason)&&(identical(other.customerAckStatus, _this.customerAckStatus) || other.customerAckStatus == _this.customerAckStatus)&&(identical(other.issuedAt, _this.issuedAt) || other.issuedAt == _this.issuedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DigitalReceipt;
  return Object.hash(runtimeType,_this.id,_this.bookingId,_this.bookingCode,_this.totalPaise,_this.reservationFeePaise,_this.remainingDuePaise,_this.actualCollectedPaise,_this.collectionMethod,_this.variancePaise,_this.varianceReason,_this.customerAckStatus,_this.issuedAt);
}

@override
String toString() {
  final _this = this as DigitalReceipt;
  return 'DigitalReceipt(id: ${_this.id}, bookingId: ${_this.bookingId}, bookingCode: ${_this.bookingCode}, totalPaise: ${_this.totalPaise}, reservationFeePaise: ${_this.reservationFeePaise}, remainingDuePaise: ${_this.remainingDuePaise}, actualCollectedPaise: ${_this.actualCollectedPaise}, collectionMethod: ${_this.collectionMethod}, variancePaise: ${_this.variancePaise}, varianceReason: ${_this.varianceReason}, customerAckStatus: ${_this.customerAckStatus}, issuedAt: ${_this.issuedAt})';
}


}

/// @nodoc
abstract mixin class $DigitalReceiptCopyWith<$Res>  {
  factory $DigitalReceiptCopyWith(DigitalReceipt value, $Res Function(DigitalReceipt) _then) = _$DigitalReceiptCopyWithImpl;
@useResult
$Res call({
 String id, String bookingId, String bookingCode, int totalPaise, int reservationFeePaise, int remainingDuePaise, int actualCollectedPaise, String collectionMethod, int variancePaise, String? varianceReason, String customerAckStatus, DateTime issuedAt
});




}
/// @nodoc
class _$DigitalReceiptCopyWithImpl<$Res>
    implements $DigitalReceiptCopyWith<$Res> {
  _$DigitalReceiptCopyWithImpl(this._self, this._then);

  final DigitalReceipt _self;
  final $Res Function(DigitalReceipt) _then;

/// Create a copy of DigitalReceipt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingId = null,Object? bookingCode = null,Object? totalPaise = null,Object? reservationFeePaise = null,Object? remainingDuePaise = null,Object? actualCollectedPaise = null,Object? collectionMethod = null,Object? variancePaise = null,Object? varianceReason = freezed,Object? customerAckStatus = null,Object? issuedAt = null,}) {
  return _then(DigitalReceipt(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,totalPaise: null == totalPaise ? _self.totalPaise : totalPaise // ignore: cast_nullable_to_non_nullable
as int,reservationFeePaise: null == reservationFeePaise ? _self.reservationFeePaise : reservationFeePaise // ignore: cast_nullable_to_non_nullable
as int,remainingDuePaise: null == remainingDuePaise ? _self.remainingDuePaise : remainingDuePaise // ignore: cast_nullable_to_non_nullable
as int,actualCollectedPaise: null == actualCollectedPaise ? _self.actualCollectedPaise : actualCollectedPaise // ignore: cast_nullable_to_non_nullable
as int,collectionMethod: null == collectionMethod ? _self.collectionMethod : collectionMethod // ignore: cast_nullable_to_non_nullable
as String,variancePaise: null == variancePaise ? _self.variancePaise : variancePaise // ignore: cast_nullable_to_non_nullable
as int,varianceReason: freezed == varianceReason ? _self.varianceReason : varianceReason // ignore: cast_nullable_to_non_nullable
as String?,customerAckStatus: null == customerAckStatus ? _self.customerAckStatus : customerAckStatus // ignore: cast_nullable_to_non_nullable
as String,issuedAt: null == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DigitalReceipt].
extension DigitalReceiptPatterns on DigitalReceipt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DigitalReceipt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DigitalReceipt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DigitalReceipt value)  $default,){
final _that = this;
switch (_that) {
case _DigitalReceipt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DigitalReceipt value)?  $default,){
final _that = this;
switch (_that) {
case _DigitalReceipt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String bookingId,  String bookingCode,  int totalPaise,  int reservationFeePaise,  int remainingDuePaise,  int actualCollectedPaise,  String collectionMethod,  int variancePaise,  String? varianceReason,  String customerAckStatus,  DateTime issuedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DigitalReceipt() when $default != null:
return $default(_that.id,_that.bookingId,_that.bookingCode,_that.totalPaise,_that.reservationFeePaise,_that.remainingDuePaise,_that.actualCollectedPaise,_that.collectionMethod,_that.variancePaise,_that.varianceReason,_that.customerAckStatus,_that.issuedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String bookingId,  String bookingCode,  int totalPaise,  int reservationFeePaise,  int remainingDuePaise,  int actualCollectedPaise,  String collectionMethod,  int variancePaise,  String? varianceReason,  String customerAckStatus,  DateTime issuedAt)  $default,) {final _that = this;
switch (_that) {
case _DigitalReceipt():
return $default(_that.id,_that.bookingId,_that.bookingCode,_that.totalPaise,_that.reservationFeePaise,_that.remainingDuePaise,_that.actualCollectedPaise,_that.collectionMethod,_that.variancePaise,_that.varianceReason,_that.customerAckStatus,_that.issuedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String bookingId,  String bookingCode,  int totalPaise,  int reservationFeePaise,  int remainingDuePaise,  int actualCollectedPaise,  String collectionMethod,  int variancePaise,  String? varianceReason,  String customerAckStatus,  DateTime issuedAt)?  $default,) {final _that = this;
switch (_that) {
case _DigitalReceipt() when $default != null:
return $default(_that.id,_that.bookingId,_that.bookingCode,_that.totalPaise,_that.reservationFeePaise,_that.remainingDuePaise,_that.actualCollectedPaise,_that.collectionMethod,_that.variancePaise,_that.varianceReason,_that.customerAckStatus,_that.issuedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DigitalReceipt implements DigitalReceipt {
  const _DigitalReceipt({required this.id, required this.bookingId, required this.bookingCode, required this.totalPaise, required this.reservationFeePaise, required this.remainingDuePaise, required this.actualCollectedPaise, required this.collectionMethod, this.variancePaise = 0, this.varianceReason, this.customerAckStatus = 'PENDING', required this.issuedAt});
  factory _DigitalReceipt.fromJson(Map<String, dynamic> json) => _$DigitalReceiptFromJson(json);

@override final  String id;
@override final  String bookingId;
@override final  String bookingCode;
@override final  int totalPaise;
@override final  int reservationFeePaise;
@override final  int remainingDuePaise;
@override final  int actualCollectedPaise;
@override final  String collectionMethod;
@override@JsonKey() final  int variancePaise;
@override final  String? varianceReason;
@override@JsonKey() final  String customerAckStatus;
@override final  DateTime issuedAt;

/// Create a copy of DigitalReceipt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DigitalReceiptCopyWith<_DigitalReceipt> get copyWith => __$DigitalReceiptCopyWithImpl<_DigitalReceipt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DigitalReceiptToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DigitalReceipt&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.totalPaise, totalPaise) || other.totalPaise == totalPaise)&&(identical(other.reservationFeePaise, reservationFeePaise) || other.reservationFeePaise == reservationFeePaise)&&(identical(other.remainingDuePaise, remainingDuePaise) || other.remainingDuePaise == remainingDuePaise)&&(identical(other.actualCollectedPaise, actualCollectedPaise) || other.actualCollectedPaise == actualCollectedPaise)&&(identical(other.collectionMethod, collectionMethod) || other.collectionMethod == collectionMethod)&&(identical(other.variancePaise, variancePaise) || other.variancePaise == variancePaise)&&(identical(other.varianceReason, varianceReason) || other.varianceReason == varianceReason)&&(identical(other.customerAckStatus, customerAckStatus) || other.customerAckStatus == customerAckStatus)&&(identical(other.issuedAt, issuedAt) || other.issuedAt == issuedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,bookingId,bookingCode,totalPaise,reservationFeePaise,remainingDuePaise,actualCollectedPaise,collectionMethod,variancePaise,varianceReason,customerAckStatus,issuedAt);
}

@override
String toString() {
    return 'DigitalReceipt(id: $id, bookingId: $bookingId, bookingCode: $bookingCode, totalPaise: $totalPaise, reservationFeePaise: $reservationFeePaise, remainingDuePaise: $remainingDuePaise, actualCollectedPaise: $actualCollectedPaise, collectionMethod: $collectionMethod, variancePaise: $variancePaise, varianceReason: $varianceReason, customerAckStatus: $customerAckStatus, issuedAt: $issuedAt)';
}


}

/// @nodoc
abstract mixin class _$DigitalReceiptCopyWith<$Res> implements $DigitalReceiptCopyWith<$Res> {
  factory _$DigitalReceiptCopyWith(_DigitalReceipt value, $Res Function(_DigitalReceipt) _then) = __$DigitalReceiptCopyWithImpl;
@override @useResult
$Res call({
 String id, String bookingId, String bookingCode, int totalPaise, int reservationFeePaise, int remainingDuePaise, int actualCollectedPaise, String collectionMethod, int variancePaise, String? varianceReason, String customerAckStatus, DateTime issuedAt
});




}
/// @nodoc
class __$DigitalReceiptCopyWithImpl<$Res>
    implements _$DigitalReceiptCopyWith<$Res> {
  __$DigitalReceiptCopyWithImpl(this._self, this._then);

  final _DigitalReceipt _self;
  final $Res Function(_DigitalReceipt) _then;

/// Create a copy of DigitalReceipt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingId = null,Object? bookingCode = null,Object? totalPaise = null,Object? reservationFeePaise = null,Object? remainingDuePaise = null,Object? actualCollectedPaise = null,Object? collectionMethod = null,Object? variancePaise = null,Object? varianceReason = freezed,Object? customerAckStatus = null,Object? issuedAt = null,}) {
  return _then(_DigitalReceipt(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,totalPaise: null == totalPaise ? _self.totalPaise : totalPaise // ignore: cast_nullable_to_non_nullable
as int,reservationFeePaise: null == reservationFeePaise ? _self.reservationFeePaise : reservationFeePaise // ignore: cast_nullable_to_non_nullable
as int,remainingDuePaise: null == remainingDuePaise ? _self.remainingDuePaise : remainingDuePaise // ignore: cast_nullable_to_non_nullable
as int,actualCollectedPaise: null == actualCollectedPaise ? _self.actualCollectedPaise : actualCollectedPaise // ignore: cast_nullable_to_non_nullable
as int,collectionMethod: null == collectionMethod ? _self.collectionMethod : collectionMethod // ignore: cast_nullable_to_non_nullable
as String,variancePaise: null == variancePaise ? _self.variancePaise : variancePaise // ignore: cast_nullable_to_non_nullable
as int,varianceReason: freezed == varianceReason ? _self.varianceReason : varianceReason // ignore: cast_nullable_to_non_nullable
as String?,customerAckStatus: null == customerAckStatus ? _self.customerAckStatus : customerAckStatus // ignore: cast_nullable_to_non_nullable
as String,issuedAt: null == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$CashfreePaymentSession {

 String get cfOrderId; String get paymentSessionId; int get amountPaise; String get environment; bool get mock;
/// Create a copy of CashfreePaymentSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CashfreePaymentSessionCopyWith<CashfreePaymentSession> get copyWith => _$CashfreePaymentSessionCopyWithImpl<CashfreePaymentSession>(this as CashfreePaymentSession, _$identity);

  /// Serializes this CashfreePaymentSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CashfreePaymentSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CashfreePaymentSession&&(identical(other.cfOrderId, _this.cfOrderId) || other.cfOrderId == _this.cfOrderId)&&(identical(other.paymentSessionId, _this.paymentSessionId) || other.paymentSessionId == _this.paymentSessionId)&&(identical(other.amountPaise, _this.amountPaise) || other.amountPaise == _this.amountPaise)&&(identical(other.environment, _this.environment) || other.environment == _this.environment)&&(identical(other.mock, _this.mock) || other.mock == _this.mock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CashfreePaymentSession;
  return Object.hash(runtimeType,_this.cfOrderId,_this.paymentSessionId,_this.amountPaise,_this.environment,_this.mock);
}

@override
String toString() {
  final _this = this as CashfreePaymentSession;
  return 'CashfreePaymentSession(cfOrderId: ${_this.cfOrderId}, paymentSessionId: ${_this.paymentSessionId}, amountPaise: ${_this.amountPaise}, environment: ${_this.environment}, mock: ${_this.mock})';
}


}

/// @nodoc
abstract mixin class $CashfreePaymentSessionCopyWith<$Res>  {
  factory $CashfreePaymentSessionCopyWith(CashfreePaymentSession value, $Res Function(CashfreePaymentSession) _then) = _$CashfreePaymentSessionCopyWithImpl;
@useResult
$Res call({
 String cfOrderId, String paymentSessionId, int amountPaise, String environment, bool mock
});




}
/// @nodoc
class _$CashfreePaymentSessionCopyWithImpl<$Res>
    implements $CashfreePaymentSessionCopyWith<$Res> {
  _$CashfreePaymentSessionCopyWithImpl(this._self, this._then);

  final CashfreePaymentSession _self;
  final $Res Function(CashfreePaymentSession) _then;

/// Create a copy of CashfreePaymentSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cfOrderId = null,Object? paymentSessionId = null,Object? amountPaise = null,Object? environment = null,Object? mock = null,}) {
  return _then(CashfreePaymentSession(
cfOrderId: null == cfOrderId ? _self.cfOrderId : cfOrderId // ignore: cast_nullable_to_non_nullable
as String,paymentSessionId: null == paymentSessionId ? _self.paymentSessionId : paymentSessionId // ignore: cast_nullable_to_non_nullable
as String,amountPaise: null == amountPaise ? _self.amountPaise : amountPaise // ignore: cast_nullable_to_non_nullable
as int,environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as String,mock: null == mock ? _self.mock : mock // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CashfreePaymentSession].
extension CashfreePaymentSessionPatterns on CashfreePaymentSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CashfreePaymentSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CashfreePaymentSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CashfreePaymentSession value)  $default,){
final _that = this;
switch (_that) {
case _CashfreePaymentSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CashfreePaymentSession value)?  $default,){
final _that = this;
switch (_that) {
case _CashfreePaymentSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cfOrderId,  String paymentSessionId,  int amountPaise,  String environment,  bool mock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CashfreePaymentSession() when $default != null:
return $default(_that.cfOrderId,_that.paymentSessionId,_that.amountPaise,_that.environment,_that.mock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cfOrderId,  String paymentSessionId,  int amountPaise,  String environment,  bool mock)  $default,) {final _that = this;
switch (_that) {
case _CashfreePaymentSession():
return $default(_that.cfOrderId,_that.paymentSessionId,_that.amountPaise,_that.environment,_that.mock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cfOrderId,  String paymentSessionId,  int amountPaise,  String environment,  bool mock)?  $default,) {final _that = this;
switch (_that) {
case _CashfreePaymentSession() when $default != null:
return $default(_that.cfOrderId,_that.paymentSessionId,_that.amountPaise,_that.environment,_that.mock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CashfreePaymentSession implements CashfreePaymentSession {
  const _CashfreePaymentSession({required this.cfOrderId, required this.paymentSessionId, required this.amountPaise, required this.environment, this.mock = false});
  factory _CashfreePaymentSession.fromJson(Map<String, dynamic> json) => _$CashfreePaymentSessionFromJson(json);

@override final  String cfOrderId;
@override final  String paymentSessionId;
@override final  int amountPaise;
@override final  String environment;
@override@JsonKey() final  bool mock;

/// Create a copy of CashfreePaymentSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CashfreePaymentSessionCopyWith<_CashfreePaymentSession> get copyWith => __$CashfreePaymentSessionCopyWithImpl<_CashfreePaymentSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CashfreePaymentSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CashfreePaymentSession&&(identical(other.cfOrderId, cfOrderId) || other.cfOrderId == cfOrderId)&&(identical(other.paymentSessionId, paymentSessionId) || other.paymentSessionId == paymentSessionId)&&(identical(other.amountPaise, amountPaise) || other.amountPaise == amountPaise)&&(identical(other.environment, environment) || other.environment == environment)&&(identical(other.mock, mock) || other.mock == mock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cfOrderId,paymentSessionId,amountPaise,environment,mock);
}

@override
String toString() {
    return 'CashfreePaymentSession(cfOrderId: $cfOrderId, paymentSessionId: $paymentSessionId, amountPaise: $amountPaise, environment: $environment, mock: $mock)';
}


}

/// @nodoc
abstract mixin class _$CashfreePaymentSessionCopyWith<$Res> implements $CashfreePaymentSessionCopyWith<$Res> {
  factory _$CashfreePaymentSessionCopyWith(_CashfreePaymentSession value, $Res Function(_CashfreePaymentSession) _then) = __$CashfreePaymentSessionCopyWithImpl;
@override @useResult
$Res call({
 String cfOrderId, String paymentSessionId, int amountPaise, String environment, bool mock
});




}
/// @nodoc
class __$CashfreePaymentSessionCopyWithImpl<$Res>
    implements _$CashfreePaymentSessionCopyWith<$Res> {
  __$CashfreePaymentSessionCopyWithImpl(this._self, this._then);

  final _CashfreePaymentSession _self;
  final $Res Function(_CashfreePaymentSession) _then;

/// Create a copy of CashfreePaymentSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cfOrderId = null,Object? paymentSessionId = null,Object? amountPaise = null,Object? environment = null,Object? mock = null,}) {
  return _then(_CashfreePaymentSession(
cfOrderId: null == cfOrderId ? _self.cfOrderId : cfOrderId // ignore: cast_nullable_to_non_nullable
as String,paymentSessionId: null == paymentSessionId ? _self.paymentSessionId : paymentSessionId // ignore: cast_nullable_to_non_nullable
as String,amountPaise: null == amountPaise ? _self.amountPaise : amountPaise // ignore: cast_nullable_to_non_nullable
as int,environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as String,mock: null == mock ? _self.mock : mock // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
