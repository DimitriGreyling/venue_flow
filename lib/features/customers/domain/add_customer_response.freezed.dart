// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_customer_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddCustomerResponse {

 String get userId;
/// Create a copy of AddCustomerResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddCustomerResponseCopyWith<AddCustomerResponse> get copyWith => _$AddCustomerResponseCopyWithImpl<AddCustomerResponse>(this as AddCustomerResponse, _$identity);

  /// Serializes this AddCustomerResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddCustomerResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddCustomerResponse&&(identical(other.userId, _this.userId) || other.userId == _this.userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddCustomerResponse;
  return Object.hash(runtimeType,_this.userId);
}

@override
String toString() {
  final _this = this as AddCustomerResponse;
  return 'AddCustomerResponse(userId: ${_this.userId})';
}


}

/// @nodoc
abstract mixin class $AddCustomerResponseCopyWith<$Res>  {
  factory $AddCustomerResponseCopyWith(AddCustomerResponse value, $Res Function(AddCustomerResponse) _then) = _$AddCustomerResponseCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class _$AddCustomerResponseCopyWithImpl<$Res>
    implements $AddCustomerResponseCopyWith<$Res> {
  _$AddCustomerResponseCopyWithImpl(this._self, this._then);

  final AddCustomerResponse _self;
  final $Res Function(AddCustomerResponse) _then;

/// Create a copy of AddCustomerResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,}) {
  return _then(AddCustomerResponse(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AddCustomerResponse].
extension AddCustomerResponsePatterns on AddCustomerResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddCustomerResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddCustomerResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddCustomerResponse value)  $default,){
final _that = this;
switch (_that) {
case _AddCustomerResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddCustomerResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AddCustomerResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddCustomerResponse() when $default != null:
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId)  $default,) {final _that = this;
switch (_that) {
case _AddCustomerResponse():
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId)?  $default,) {final _that = this;
switch (_that) {
case _AddCustomerResponse() when $default != null:
return $default(_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddCustomerResponse implements AddCustomerResponse {
  const _AddCustomerResponse({required this.userId});
  factory _AddCustomerResponse.fromJson(Map<String, dynamic> json) => _$AddCustomerResponseFromJson(json);

@override final  String userId;

/// Create a copy of AddCustomerResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddCustomerResponseCopyWith<_AddCustomerResponse> get copyWith => __$AddCustomerResponseCopyWithImpl<_AddCustomerResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddCustomerResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddCustomerResponse&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId);
}

@override
String toString() {
    return 'AddCustomerResponse(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$AddCustomerResponseCopyWith<$Res> implements $AddCustomerResponseCopyWith<$Res> {
  factory _$AddCustomerResponseCopyWith(_AddCustomerResponse value, $Res Function(_AddCustomerResponse) _then) = __$AddCustomerResponseCopyWithImpl;
@override @useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$AddCustomerResponseCopyWithImpl<$Res>
    implements _$AddCustomerResponseCopyWith<$Res> {
  __$AddCustomerResponseCopyWithImpl(this._self, this._then);

  final _AddCustomerResponse _self;
  final $Res Function(_AddCustomerResponse) _then;

/// Create a copy of AddCustomerResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_AddCustomerResponse(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
