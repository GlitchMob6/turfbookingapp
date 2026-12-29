// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'platform_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LegalLinks {

 String get privacyPolicyUrl; String get termsUrl; String get accountDeletionUrl;
/// Create a copy of LegalLinks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegalLinksCopyWith<LegalLinks> get copyWith => _$LegalLinksCopyWithImpl<LegalLinks>(this as LegalLinks, _$identity);

  /// Serializes this LegalLinks to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LegalLinks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LegalLinks&&(identical(other.privacyPolicyUrl, _this.privacyPolicyUrl) || other.privacyPolicyUrl == _this.privacyPolicyUrl)&&(identical(other.termsUrl, _this.termsUrl) || other.termsUrl == _this.termsUrl)&&(identical(other.accountDeletionUrl, _this.accountDeletionUrl) || other.accountDeletionUrl == _this.accountDeletionUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LegalLinks;
  return Object.hash(runtimeType,_this.privacyPolicyUrl,_this.termsUrl,_this.accountDeletionUrl);
}

@override
String toString() {
  final _this = this as LegalLinks;
  return 'LegalLinks(privacyPolicyUrl: ${_this.privacyPolicyUrl}, termsUrl: ${_this.termsUrl}, accountDeletionUrl: ${_this.accountDeletionUrl})';
}


}

/// @nodoc
abstract mixin class $LegalLinksCopyWith<$Res>  {
  factory $LegalLinksCopyWith(LegalLinks value, $Res Function(LegalLinks) _then) = _$LegalLinksCopyWithImpl;
@useResult
$Res call({
 String privacyPolicyUrl, String termsUrl, String accountDeletionUrl
});




}
/// @nodoc
class _$LegalLinksCopyWithImpl<$Res>
    implements $LegalLinksCopyWith<$Res> {
  _$LegalLinksCopyWithImpl(this._self, this._then);

  final LegalLinks _self;
  final $Res Function(LegalLinks) _then;

/// Create a copy of LegalLinks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? privacyPolicyUrl = null,Object? termsUrl = null,Object? accountDeletionUrl = null,}) {
  return _then(LegalLinks(
privacyPolicyUrl: null == privacyPolicyUrl ? _self.privacyPolicyUrl : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
as String,termsUrl: null == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String,accountDeletionUrl: null == accountDeletionUrl ? _self.accountDeletionUrl : accountDeletionUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LegalLinks].
extension LegalLinksPatterns on LegalLinks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LegalLinks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LegalLinks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LegalLinks value)  $default,){
final _that = this;
switch (_that) {
case _LegalLinks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LegalLinks value)?  $default,){
final _that = this;
switch (_that) {
case _LegalLinks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String privacyPolicyUrl,  String termsUrl,  String accountDeletionUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LegalLinks() when $default != null:
return $default(_that.privacyPolicyUrl,_that.termsUrl,_that.accountDeletionUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String privacyPolicyUrl,  String termsUrl,  String accountDeletionUrl)  $default,) {final _that = this;
switch (_that) {
case _LegalLinks():
return $default(_that.privacyPolicyUrl,_that.termsUrl,_that.accountDeletionUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String privacyPolicyUrl,  String termsUrl,  String accountDeletionUrl)?  $default,) {final _that = this;
switch (_that) {
case _LegalLinks() when $default != null:
return $default(_that.privacyPolicyUrl,_that.termsUrl,_that.accountDeletionUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LegalLinks implements LegalLinks {
  const _LegalLinks({this.privacyPolicyUrl = '', this.termsUrl = '', this.accountDeletionUrl = ''});
  factory _LegalLinks.fromJson(Map<String, dynamic> json) => _$LegalLinksFromJson(json);

@override@JsonKey() final  String privacyPolicyUrl;
@override@JsonKey() final  String termsUrl;
@override@JsonKey() final  String accountDeletionUrl;

/// Create a copy of LegalLinks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LegalLinksCopyWith<_LegalLinks> get copyWith => __$LegalLinksCopyWithImpl<_LegalLinks>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LegalLinksToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LegalLinks&&(identical(other.privacyPolicyUrl, privacyPolicyUrl) || other.privacyPolicyUrl == privacyPolicyUrl)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.accountDeletionUrl, accountDeletionUrl) || other.accountDeletionUrl == accountDeletionUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,privacyPolicyUrl,termsUrl,accountDeletionUrl);
}

@override
String toString() {
    return 'LegalLinks(privacyPolicyUrl: $privacyPolicyUrl, termsUrl: $termsUrl, accountDeletionUrl: $accountDeletionUrl)';
}


}

/// @nodoc
abstract mixin class _$LegalLinksCopyWith<$Res> implements $LegalLinksCopyWith<$Res> {
  factory _$LegalLinksCopyWith(_LegalLinks value, $Res Function(_LegalLinks) _then) = __$LegalLinksCopyWithImpl;
@override @useResult
$Res call({
 String privacyPolicyUrl, String termsUrl, String accountDeletionUrl
});




}
/// @nodoc
class __$LegalLinksCopyWithImpl<$Res>
    implements _$LegalLinksCopyWith<$Res> {
  __$LegalLinksCopyWithImpl(this._self, this._then);

  final _LegalLinks _self;
  final $Res Function(_LegalLinks) _then;

/// Create a copy of LegalLinks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? privacyPolicyUrl = null,Object? termsUrl = null,Object? accountDeletionUrl = null,}) {
  return _then(_LegalLinks(
privacyPolicyUrl: null == privacyPolicyUrl ? _self.privacyPolicyUrl : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
as String,termsUrl: null == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String,accountDeletionUrl: null == accountDeletionUrl ? _self.accountDeletionUrl : accountDeletionUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DiscoveryConfig {

 List<String> get enabledFilters; String get defaultSort;
/// Create a copy of DiscoveryConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoveryConfigCopyWith<DiscoveryConfig> get copyWith => _$DiscoveryConfigCopyWithImpl<DiscoveryConfig>(this as DiscoveryConfig, _$identity);

  /// Serializes this DiscoveryConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DiscoveryConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoveryConfig&&const DeepCollectionEquality().equals(other.enabledFilters, _this.enabledFilters)&&(identical(other.defaultSort, _this.defaultSort) || other.defaultSort == _this.defaultSort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DiscoveryConfig;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.enabledFilters),_this.defaultSort);
}

@override
String toString() {
  final _this = this as DiscoveryConfig;
  return 'DiscoveryConfig(enabledFilters: ${_this.enabledFilters}, defaultSort: ${_this.defaultSort})';
}


}

/// @nodoc
abstract mixin class $DiscoveryConfigCopyWith<$Res>  {
  factory $DiscoveryConfigCopyWith(DiscoveryConfig value, $Res Function(DiscoveryConfig) _then) = _$DiscoveryConfigCopyWithImpl;
@useResult
$Res call({
 List<String> enabledFilters, String defaultSort
});




}
/// @nodoc
class _$DiscoveryConfigCopyWithImpl<$Res>
    implements $DiscoveryConfigCopyWith<$Res> {
  _$DiscoveryConfigCopyWithImpl(this._self, this._then);

  final DiscoveryConfig _self;
  final $Res Function(DiscoveryConfig) _then;

/// Create a copy of DiscoveryConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabledFilters = null,Object? defaultSort = null,}) {
  return _then(DiscoveryConfig(
enabledFilters: null == enabledFilters ? _self.enabledFilters : enabledFilters // ignore: cast_nullable_to_non_nullable
as List<String>,defaultSort: null == defaultSort ? _self.defaultSort : defaultSort // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DiscoveryConfig].
extension DiscoveryConfigPatterns on DiscoveryConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscoveryConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscoveryConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscoveryConfig value)  $default,){
final _that = this;
switch (_that) {
case _DiscoveryConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscoveryConfig value)?  $default,){
final _that = this;
switch (_that) {
case _DiscoveryConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> enabledFilters,  String defaultSort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscoveryConfig() when $default != null:
return $default(_that.enabledFilters,_that.defaultSort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> enabledFilters,  String defaultSort)  $default,) {final _that = this;
switch (_that) {
case _DiscoveryConfig():
return $default(_that.enabledFilters,_that.defaultSort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> enabledFilters,  String defaultSort)?  $default,) {final _that = this;
switch (_that) {
case _DiscoveryConfig() when $default != null:
return $default(_that.enabledFilters,_that.defaultSort);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiscoveryConfig implements DiscoveryConfig {
  const _DiscoveryConfig({ List<String> enabledFilters = const ['price', 'date', 'availability', 'distance', 'rating', 'amenities', 'sports', 'operatingHours'], this.defaultSort = 'rating_desc'}): _enabledFilters = enabledFilters;
  factory _DiscoveryConfig.fromJson(Map<String, dynamic> json) => _$DiscoveryConfigFromJson(json);

 final  List<String> _enabledFilters;
@override@JsonKey() List<String> get enabledFilters {
  if (_enabledFilters is EqualUnmodifiableListView) return _enabledFilters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_enabledFilters);
}

@override@JsonKey() final  String defaultSort;

/// Create a copy of DiscoveryConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoveryConfigCopyWith<_DiscoveryConfig> get copyWith => __$DiscoveryConfigCopyWithImpl<_DiscoveryConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiscoveryConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoveryConfig&&const DeepCollectionEquality().equals(other.enabledFilters, _enabledFilters)&&(identical(other.defaultSort, defaultSort) || other.defaultSort == defaultSort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_enabledFilters),defaultSort);
}

@override
String toString() {
    return 'DiscoveryConfig(enabledFilters: $enabledFilters, defaultSort: $defaultSort)';
}


}

/// @nodoc
abstract mixin class _$DiscoveryConfigCopyWith<$Res> implements $DiscoveryConfigCopyWith<$Res> {
  factory _$DiscoveryConfigCopyWith(_DiscoveryConfig value, $Res Function(_DiscoveryConfig) _then) = __$DiscoveryConfigCopyWithImpl;
@override @useResult
$Res call({
 List<String> enabledFilters, String defaultSort
});




}
/// @nodoc
class __$DiscoveryConfigCopyWithImpl<$Res>
    implements _$DiscoveryConfigCopyWith<$Res> {
  __$DiscoveryConfigCopyWithImpl(this._self, this._then);

  final _DiscoveryConfig _self;
  final $Res Function(_DiscoveryConfig) _then;

/// Create a copy of DiscoveryConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabledFilters = null,Object? defaultSort = null,}) {
  return _then(_DiscoveryConfig(
enabledFilters: null == enabledFilters ? _self._enabledFilters : enabledFilters // ignore: cast_nullable_to_non_nullable
as List<String>,defaultSort: null == defaultSort ? _self.defaultSort : defaultSort // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PaymentConfig {

 String get provider; bool get cashfreeMockMode;
/// Create a copy of PaymentConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentConfigCopyWith<PaymentConfig> get copyWith => _$PaymentConfigCopyWithImpl<PaymentConfig>(this as PaymentConfig, _$identity);

  /// Serializes this PaymentConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaymentConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentConfig&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.cashfreeMockMode, _this.cashfreeMockMode) || other.cashfreeMockMode == _this.cashfreeMockMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaymentConfig;
  return Object.hash(runtimeType,_this.provider,_this.cashfreeMockMode);
}

@override
String toString() {
  final _this = this as PaymentConfig;
  return 'PaymentConfig(provider: ${_this.provider}, cashfreeMockMode: ${_this.cashfreeMockMode})';
}


}

/// @nodoc
abstract mixin class $PaymentConfigCopyWith<$Res>  {
  factory $PaymentConfigCopyWith(PaymentConfig value, $Res Function(PaymentConfig) _then) = _$PaymentConfigCopyWithImpl;
@useResult
$Res call({
 String provider, bool cashfreeMockMode
});




}
/// @nodoc
class _$PaymentConfigCopyWithImpl<$Res>
    implements $PaymentConfigCopyWith<$Res> {
  _$PaymentConfigCopyWithImpl(this._self, this._then);

  final PaymentConfig _self;
  final $Res Function(PaymentConfig) _then;

/// Create a copy of PaymentConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = null,Object? cashfreeMockMode = null,}) {
  return _then(PaymentConfig(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,cashfreeMockMode: null == cashfreeMockMode ? _self.cashfreeMockMode : cashfreeMockMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentConfig].
extension PaymentConfigPatterns on PaymentConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentConfig value)  $default,){
final _that = this;
switch (_that) {
case _PaymentConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String provider,  bool cashfreeMockMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentConfig() when $default != null:
return $default(_that.provider,_that.cashfreeMockMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String provider,  bool cashfreeMockMode)  $default,) {final _that = this;
switch (_that) {
case _PaymentConfig():
return $default(_that.provider,_that.cashfreeMockMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String provider,  bool cashfreeMockMode)?  $default,) {final _that = this;
switch (_that) {
case _PaymentConfig() when $default != null:
return $default(_that.provider,_that.cashfreeMockMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentConfig implements PaymentConfig {
  const _PaymentConfig({this.provider = 'CASHFREE', this.cashfreeMockMode = false});
  factory _PaymentConfig.fromJson(Map<String, dynamic> json) => _$PaymentConfigFromJson(json);

@override@JsonKey() final  String provider;
@override@JsonKey() final  bool cashfreeMockMode;

/// Create a copy of PaymentConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentConfigCopyWith<_PaymentConfig> get copyWith => __$PaymentConfigCopyWithImpl<_PaymentConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentConfig&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.cashfreeMockMode, cashfreeMockMode) || other.cashfreeMockMode == cashfreeMockMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,provider,cashfreeMockMode);
}

@override
String toString() {
    return 'PaymentConfig(provider: $provider, cashfreeMockMode: $cashfreeMockMode)';
}


}

/// @nodoc
abstract mixin class _$PaymentConfigCopyWith<$Res> implements $PaymentConfigCopyWith<$Res> {
  factory _$PaymentConfigCopyWith(_PaymentConfig value, $Res Function(_PaymentConfig) _then) = __$PaymentConfigCopyWithImpl;
@override @useResult
$Res call({
 String provider, bool cashfreeMockMode
});




}
/// @nodoc
class __$PaymentConfigCopyWithImpl<$Res>
    implements _$PaymentConfigCopyWith<$Res> {
  __$PaymentConfigCopyWithImpl(this._self, this._then);

  final _PaymentConfig _self;
  final $Res Function(_PaymentConfig) _then;

/// Create a copy of PaymentConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = null,Object? cashfreeMockMode = null,}) {
  return _then(_PaymentConfig(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,cashfreeMockMode: null == cashfreeMockMode ? _self.cashfreeMockMode : cashfreeMockMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AuthConfig {

 bool get googleEnabled; String get googleWebClientId;
/// Create a copy of AuthConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthConfigCopyWith<AuthConfig> get copyWith => _$AuthConfigCopyWithImpl<AuthConfig>(this as AuthConfig, _$identity);

  /// Serializes this AuthConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthConfig&&(identical(other.googleEnabled, _this.googleEnabled) || other.googleEnabled == _this.googleEnabled)&&(identical(other.googleWebClientId, _this.googleWebClientId) || other.googleWebClientId == _this.googleWebClientId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthConfig;
  return Object.hash(runtimeType,_this.googleEnabled,_this.googleWebClientId);
}

@override
String toString() {
  final _this = this as AuthConfig;
  return 'AuthConfig(googleEnabled: ${_this.googleEnabled}, googleWebClientId: ${_this.googleWebClientId})';
}


}

/// @nodoc
abstract mixin class $AuthConfigCopyWith<$Res>  {
  factory $AuthConfigCopyWith(AuthConfig value, $Res Function(AuthConfig) _then) = _$AuthConfigCopyWithImpl;
@useResult
$Res call({
 bool googleEnabled, String googleWebClientId
});




}
/// @nodoc
class _$AuthConfigCopyWithImpl<$Res>
    implements $AuthConfigCopyWith<$Res> {
  _$AuthConfigCopyWithImpl(this._self, this._then);

  final AuthConfig _self;
  final $Res Function(AuthConfig) _then;

/// Create a copy of AuthConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? googleEnabled = null,Object? googleWebClientId = null,}) {
  return _then(AuthConfig(
googleEnabled: null == googleEnabled ? _self.googleEnabled : googleEnabled // ignore: cast_nullable_to_non_nullable
as bool,googleWebClientId: null == googleWebClientId ? _self.googleWebClientId : googleWebClientId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthConfig].
extension AuthConfigPatterns on AuthConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthConfig value)  $default,){
final _that = this;
switch (_that) {
case _AuthConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AuthConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool googleEnabled,  String googleWebClientId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthConfig() when $default != null:
return $default(_that.googleEnabled,_that.googleWebClientId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool googleEnabled,  String googleWebClientId)  $default,) {final _that = this;
switch (_that) {
case _AuthConfig():
return $default(_that.googleEnabled,_that.googleWebClientId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool googleEnabled,  String googleWebClientId)?  $default,) {final _that = this;
switch (_that) {
case _AuthConfig() when $default != null:
return $default(_that.googleEnabled,_that.googleWebClientId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthConfig implements AuthConfig {
  const _AuthConfig({this.googleEnabled = false, this.googleWebClientId = ''});
  factory _AuthConfig.fromJson(Map<String, dynamic> json) => _$AuthConfigFromJson(json);

@override@JsonKey() final  bool googleEnabled;
@override@JsonKey() final  String googleWebClientId;

/// Create a copy of AuthConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthConfigCopyWith<_AuthConfig> get copyWith => __$AuthConfigCopyWithImpl<_AuthConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthConfig&&(identical(other.googleEnabled, googleEnabled) || other.googleEnabled == googleEnabled)&&(identical(other.googleWebClientId, googleWebClientId) || other.googleWebClientId == googleWebClientId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,googleEnabled,googleWebClientId);
}

@override
String toString() {
    return 'AuthConfig(googleEnabled: $googleEnabled, googleWebClientId: $googleWebClientId)';
}


}

/// @nodoc
abstract mixin class _$AuthConfigCopyWith<$Res> implements $AuthConfigCopyWith<$Res> {
  factory _$AuthConfigCopyWith(_AuthConfig value, $Res Function(_AuthConfig) _then) = __$AuthConfigCopyWithImpl;
@override @useResult
$Res call({
 bool googleEnabled, String googleWebClientId
});




}
/// @nodoc
class __$AuthConfigCopyWithImpl<$Res>
    implements _$AuthConfigCopyWith<$Res> {
  __$AuthConfigCopyWithImpl(this._self, this._then);

  final _AuthConfig _self;
  final $Res Function(_AuthConfig) _then;

/// Create a copy of AuthConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? googleEnabled = null,Object? googleWebClientId = null,}) {
  return _then(_AuthConfig(
googleEnabled: null == googleEnabled ? _self.googleEnabled : googleEnabled // ignore: cast_nullable_to_non_nullable
as bool,googleWebClientId: null == googleWebClientId ? _self.googleWebClientId : googleWebClientId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PlatformConfig {

 String get brandName; String get shortName; String get supportPhone; String get defaultTimezone; String get mvpSport; LegalLinks get legal; DiscoveryConfig get discovery; PaymentConfig get payments; AuthConfig get auth; String get minSupportedAndroidVersion;
/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlatformConfigCopyWith<PlatformConfig> get copyWith => _$PlatformConfigCopyWithImpl<PlatformConfig>(this as PlatformConfig, _$identity);

  /// Serializes this PlatformConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlatformConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlatformConfig&&(identical(other.brandName, _this.brandName) || other.brandName == _this.brandName)&&(identical(other.shortName, _this.shortName) || other.shortName == _this.shortName)&&(identical(other.supportPhone, _this.supportPhone) || other.supportPhone == _this.supportPhone)&&(identical(other.defaultTimezone, _this.defaultTimezone) || other.defaultTimezone == _this.defaultTimezone)&&(identical(other.mvpSport, _this.mvpSport) || other.mvpSport == _this.mvpSport)&&(identical(other.legal, _this.legal) || other.legal == _this.legal)&&(identical(other.discovery, _this.discovery) || other.discovery == _this.discovery)&&(identical(other.payments, _this.payments) || other.payments == _this.payments)&&(identical(other.auth, _this.auth) || other.auth == _this.auth)&&(identical(other.minSupportedAndroidVersion, _this.minSupportedAndroidVersion) || other.minSupportedAndroidVersion == _this.minSupportedAndroidVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlatformConfig;
  return Object.hash(runtimeType,_this.brandName,_this.shortName,_this.supportPhone,_this.defaultTimezone,_this.mvpSport,_this.legal,_this.discovery,_this.payments,_this.auth,_this.minSupportedAndroidVersion);
}

@override
String toString() {
  final _this = this as PlatformConfig;
  return 'PlatformConfig(brandName: ${_this.brandName}, shortName: ${_this.shortName}, supportPhone: ${_this.supportPhone}, defaultTimezone: ${_this.defaultTimezone}, mvpSport: ${_this.mvpSport}, legal: ${_this.legal}, discovery: ${_this.discovery}, payments: ${_this.payments}, auth: ${_this.auth}, minSupportedAndroidVersion: ${_this.minSupportedAndroidVersion})';
}


}

/// @nodoc
abstract mixin class $PlatformConfigCopyWith<$Res>  {
  factory $PlatformConfigCopyWith(PlatformConfig value, $Res Function(PlatformConfig) _then) = _$PlatformConfigCopyWithImpl;
@useResult
$Res call({
 String brandName, String shortName, String supportPhone, String defaultTimezone, String mvpSport, LegalLinks legal, DiscoveryConfig discovery, PaymentConfig payments, AuthConfig auth, String minSupportedAndroidVersion
});


$LegalLinksCopyWith<$Res> get legal;$DiscoveryConfigCopyWith<$Res> get discovery;$PaymentConfigCopyWith<$Res> get payments;$AuthConfigCopyWith<$Res> get auth;

}
/// @nodoc
class _$PlatformConfigCopyWithImpl<$Res>
    implements $PlatformConfigCopyWith<$Res> {
  _$PlatformConfigCopyWithImpl(this._self, this._then);

  final PlatformConfig _self;
  final $Res Function(PlatformConfig) _then;

/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? brandName = null,Object? shortName = null,Object? supportPhone = null,Object? defaultTimezone = null,Object? mvpSport = null,Object? legal = null,Object? discovery = null,Object? payments = null,Object? auth = null,Object? minSupportedAndroidVersion = null,}) {
  return _then(PlatformConfig(
brandName: null == brandName ? _self.brandName : brandName // ignore: cast_nullable_to_non_nullable
as String,shortName: null == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String,supportPhone: null == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String,defaultTimezone: null == defaultTimezone ? _self.defaultTimezone : defaultTimezone // ignore: cast_nullable_to_non_nullable
as String,mvpSport: null == mvpSport ? _self.mvpSport : mvpSport // ignore: cast_nullable_to_non_nullable
as String,legal: null == legal ? _self.legal : legal // ignore: cast_nullable_to_non_nullable
as LegalLinks,discovery: null == discovery ? _self.discovery : discovery // ignore: cast_nullable_to_non_nullable
as DiscoveryConfig,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as PaymentConfig,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AuthConfig,minSupportedAndroidVersion: null == minSupportedAndroidVersion ? _self.minSupportedAndroidVersion : minSupportedAndroidVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegalLinksCopyWith<$Res> get legal {
  
  return $LegalLinksCopyWith<$Res>(_self.legal, (value) {
    return _then(_self.copyWith(legal: value));
  });
}/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiscoveryConfigCopyWith<$Res> get discovery {
  
  return $DiscoveryConfigCopyWith<$Res>(_self.discovery, (value) {
    return _then(_self.copyWith(discovery: value));
  });
}/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentConfigCopyWith<$Res> get payments {
  
  return $PaymentConfigCopyWith<$Res>(_self.payments, (value) {
    return _then(_self.copyWith(payments: value));
  });
}/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthConfigCopyWith<$Res> get auth {
  
  return $AuthConfigCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlatformConfig].
extension PlatformConfigPatterns on PlatformConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlatformConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlatformConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlatformConfig value)  $default,){
final _that = this;
switch (_that) {
case _PlatformConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlatformConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PlatformConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String brandName,  String shortName,  String supportPhone,  String defaultTimezone,  String mvpSport,  LegalLinks legal,  DiscoveryConfig discovery,  PaymentConfig payments,  AuthConfig auth,  String minSupportedAndroidVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlatformConfig() when $default != null:
return $default(_that.brandName,_that.shortName,_that.supportPhone,_that.defaultTimezone,_that.mvpSport,_that.legal,_that.discovery,_that.payments,_that.auth,_that.minSupportedAndroidVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String brandName,  String shortName,  String supportPhone,  String defaultTimezone,  String mvpSport,  LegalLinks legal,  DiscoveryConfig discovery,  PaymentConfig payments,  AuthConfig auth,  String minSupportedAndroidVersion)  $default,) {final _that = this;
switch (_that) {
case _PlatformConfig():
return $default(_that.brandName,_that.shortName,_that.supportPhone,_that.defaultTimezone,_that.mvpSport,_that.legal,_that.discovery,_that.payments,_that.auth,_that.minSupportedAndroidVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String brandName,  String shortName,  String supportPhone,  String defaultTimezone,  String mvpSport,  LegalLinks legal,  DiscoveryConfig discovery,  PaymentConfig payments,  AuthConfig auth,  String minSupportedAndroidVersion)?  $default,) {final _that = this;
switch (_that) {
case _PlatformConfig() when $default != null:
return $default(_that.brandName,_that.shortName,_that.supportPhone,_that.defaultTimezone,_that.mvpSport,_that.legal,_that.discovery,_that.payments,_that.auth,_that.minSupportedAndroidVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlatformConfig implements PlatformConfig {
  const _PlatformConfig({this.brandName = 'Bookyourplace', this.shortName = 'BYT', this.supportPhone = '', this.defaultTimezone = 'Asia/Kolkata', this.mvpSport = 'cricket', this.legal = const LegalLinks(), this.discovery = const DiscoveryConfig(), this.payments = const PaymentConfig(), this.auth = const AuthConfig(), this.minSupportedAndroidVersion = '1.0.0'});
  factory _PlatformConfig.fromJson(Map<String, dynamic> json) => _$PlatformConfigFromJson(json);

@override@JsonKey() final  String brandName;
@override@JsonKey() final  String shortName;
@override@JsonKey() final  String supportPhone;
@override@JsonKey() final  String defaultTimezone;
@override@JsonKey() final  String mvpSport;
@override@JsonKey() final  LegalLinks legal;
@override@JsonKey() final  DiscoveryConfig discovery;
@override@JsonKey() final  PaymentConfig payments;
@override@JsonKey() final  AuthConfig auth;
@override@JsonKey() final  String minSupportedAndroidVersion;

/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlatformConfigCopyWith<_PlatformConfig> get copyWith => __$PlatformConfigCopyWithImpl<_PlatformConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlatformConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlatformConfig&&(identical(other.brandName, brandName) || other.brandName == brandName)&&(identical(other.shortName, shortName) || other.shortName == shortName)&&(identical(other.supportPhone, supportPhone) || other.supportPhone == supportPhone)&&(identical(other.defaultTimezone, defaultTimezone) || other.defaultTimezone == defaultTimezone)&&(identical(other.mvpSport, mvpSport) || other.mvpSport == mvpSport)&&(identical(other.legal, legal) || other.legal == legal)&&(identical(other.discovery, discovery) || other.discovery == discovery)&&(identical(other.payments, payments) || other.payments == payments)&&(identical(other.auth, auth) || other.auth == auth)&&(identical(other.minSupportedAndroidVersion, minSupportedAndroidVersion) || other.minSupportedAndroidVersion == minSupportedAndroidVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,brandName,shortName,supportPhone,defaultTimezone,mvpSport,legal,discovery,payments,auth,minSupportedAndroidVersion);
}

@override
String toString() {
    return 'PlatformConfig(brandName: $brandName, shortName: $shortName, supportPhone: $supportPhone, defaultTimezone: $defaultTimezone, mvpSport: $mvpSport, legal: $legal, discovery: $discovery, payments: $payments, auth: $auth, minSupportedAndroidVersion: $minSupportedAndroidVersion)';
}


}

/// @nodoc
abstract mixin class _$PlatformConfigCopyWith<$Res> implements $PlatformConfigCopyWith<$Res> {
  factory _$PlatformConfigCopyWith(_PlatformConfig value, $Res Function(_PlatformConfig) _then) = __$PlatformConfigCopyWithImpl;
@override @useResult
$Res call({
 String brandName, String shortName, String supportPhone, String defaultTimezone, String mvpSport, LegalLinks legal, DiscoveryConfig discovery, PaymentConfig payments, AuthConfig auth, String minSupportedAndroidVersion
});


@override $LegalLinksCopyWith<$Res> get legal;@override $DiscoveryConfigCopyWith<$Res> get discovery;@override $PaymentConfigCopyWith<$Res> get payments;@override $AuthConfigCopyWith<$Res> get auth;

}
/// @nodoc
class __$PlatformConfigCopyWithImpl<$Res>
    implements _$PlatformConfigCopyWith<$Res> {
  __$PlatformConfigCopyWithImpl(this._self, this._then);

  final _PlatformConfig _self;
  final $Res Function(_PlatformConfig) _then;

/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? brandName = null,Object? shortName = null,Object? supportPhone = null,Object? defaultTimezone = null,Object? mvpSport = null,Object? legal = null,Object? discovery = null,Object? payments = null,Object? auth = null,Object? minSupportedAndroidVersion = null,}) {
  return _then(_PlatformConfig(
brandName: null == brandName ? _self.brandName : brandName // ignore: cast_nullable_to_non_nullable
as String,shortName: null == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String,supportPhone: null == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String,defaultTimezone: null == defaultTimezone ? _self.defaultTimezone : defaultTimezone // ignore: cast_nullable_to_non_nullable
as String,mvpSport: null == mvpSport ? _self.mvpSport : mvpSport // ignore: cast_nullable_to_non_nullable
as String,legal: null == legal ? _self.legal : legal // ignore: cast_nullable_to_non_nullable
as LegalLinks,discovery: null == discovery ? _self.discovery : discovery // ignore: cast_nullable_to_non_nullable
as DiscoveryConfig,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as PaymentConfig,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AuthConfig,minSupportedAndroidVersion: null == minSupportedAndroidVersion ? _self.minSupportedAndroidVersion : minSupportedAndroidVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegalLinksCopyWith<$Res> get legal {
  
  return $LegalLinksCopyWith<$Res>(_self.legal, (value) {
    return _then(_self.copyWith(legal: value));
  });
}/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiscoveryConfigCopyWith<$Res> get discovery {
  
  return $DiscoveryConfigCopyWith<$Res>(_self.discovery, (value) {
    return _then(_self.copyWith(discovery: value));
  });
}/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentConfigCopyWith<$Res> get payments {
  
  return $PaymentConfigCopyWith<$Res>(_self.payments, (value) {
    return _then(_self.copyWith(payments: value));
  });
}/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthConfigCopyWith<$Res> get auth {
  
  return $AuthConfigCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}
}

// dart format on
