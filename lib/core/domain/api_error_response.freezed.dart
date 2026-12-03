// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_error_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApiErrorResponse<T> {

 bool get success; String? get message;@JsonKey(fromJson: UtilsHelper.codeFromJson, toJson: UtilsHelper.codeToJson) OperationResultCode? get code; String? get detail; Map<String, List<String>>? get errors; String? get traceId;
/// Create a copy of ApiErrorResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiErrorResponseCopyWith<T, ApiErrorResponse<T>> get copyWith => _$ApiErrorResponseCopyWithImpl<T, ApiErrorResponse<T>>(this as ApiErrorResponse<T>, _$identity);

  /// Serializes this ApiErrorResponse to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);


@override
bool operator ==(Object other) {
  final _this = this as ApiErrorResponse<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiErrorResponse<T>&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.detail, _this.detail) || other.detail == _this.detail)&&const DeepCollectionEquality().equals(other.errors, _this.errors)&&(identical(other.traceId, _this.traceId) || other.traceId == _this.traceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiErrorResponse<T>;
  return Object.hash(runtimeType,_this.success,_this.message,_this.code,_this.detail,const DeepCollectionEquality().hash(_this.errors),_this.traceId);
}

@override
String toString() {
  final _this = this as ApiErrorResponse<T>;
  return 'ApiErrorResponse<$T>(success: ${_this.success}, message: ${_this.message}, code: ${_this.code}, detail: ${_this.detail}, errors: ${_this.errors}, traceId: ${_this.traceId})';
}


}

/// @nodoc
abstract mixin class $ApiErrorResponseCopyWith<T,$Res>  {
  factory $ApiErrorResponseCopyWith(ApiErrorResponse<T> value, $Res Function(ApiErrorResponse<T>) _then) = _$ApiErrorResponseCopyWithImpl;
@useResult
$Res call({
 bool success, String? message,@JsonKey(fromJson: UtilsHelper.codeFromJson, toJson: UtilsHelper.codeToJson) OperationResultCode? code, String? detail, Map<String, List<String>>? errors, String? traceId
});




}
/// @nodoc
class _$ApiErrorResponseCopyWithImpl<T,$Res>
    implements $ApiErrorResponseCopyWith<T, $Res> {
  _$ApiErrorResponseCopyWithImpl(this._self, this._then);

  final ApiErrorResponse<T> _self;
  final $Res Function(ApiErrorResponse<T>) _then;

/// Create a copy of ApiErrorResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? message = freezed,Object? code = freezed,Object? detail = freezed,Object? errors = freezed,Object? traceId = freezed,}) {
  return _then(ApiErrorResponse(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as OperationResultCode?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,errors: freezed == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>?,traceId: freezed == traceId ? _self.traceId : traceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiErrorResponse].
extension ApiErrorResponsePatterns<T> on ApiErrorResponse<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiErrorResponse<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiErrorResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiErrorResponse<T> value)  $default,){
final _that = this;
switch (_that) {
case _ApiErrorResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiErrorResponse<T> value)?  $default,){
final _that = this;
switch (_that) {
case _ApiErrorResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  String? message, @JsonKey(fromJson: UtilsHelper.codeFromJson, toJson: UtilsHelper.codeToJson)  OperationResultCode? code,  String? detail,  Map<String, List<String>>? errors,  String? traceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiErrorResponse() when $default != null:
return $default(_that.success,_that.message,_that.code,_that.detail,_that.errors,_that.traceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  String? message, @JsonKey(fromJson: UtilsHelper.codeFromJson, toJson: UtilsHelper.codeToJson)  OperationResultCode? code,  String? detail,  Map<String, List<String>>? errors,  String? traceId)  $default,) {final _that = this;
switch (_that) {
case _ApiErrorResponse():
return $default(_that.success,_that.message,_that.code,_that.detail,_that.errors,_that.traceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  String? message, @JsonKey(fromJson: UtilsHelper.codeFromJson, toJson: UtilsHelper.codeToJson)  OperationResultCode? code,  String? detail,  Map<String, List<String>>? errors,  String? traceId)?  $default,) {final _that = this;
switch (_that) {
case _ApiErrorResponse() when $default != null:
return $default(_that.success,_that.message,_that.code,_that.detail,_that.errors,_that.traceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)

class _ApiErrorResponse<T> implements ApiErrorResponse<T> {
  const _ApiErrorResponse({required this.success, this.message, @JsonKey(fromJson: UtilsHelper.codeFromJson, toJson: UtilsHelper.codeToJson) this.code = OperationResultCode.conflict, this.detail,  Map<String, List<String>>? errors, this.traceId}): _errors = errors;
  factory _ApiErrorResponse.fromJson(Map<String, dynamic> json,T Function(Object?) fromJsonT) => _$ApiErrorResponseFromJson(json,fromJsonT);

@override final  bool success;
@override final  String? message;
@override@JsonKey(fromJson: UtilsHelper.codeFromJson, toJson: UtilsHelper.codeToJson) final  OperationResultCode? code;
@override final  String? detail;
 final  Map<String, List<String>>? _errors;
@override Map<String, List<String>>? get errors {
  final value = _errors;
  if (value == null) return null;
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? traceId;

/// Create a copy of ApiErrorResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiErrorResponseCopyWith<T, _ApiErrorResponse<T>> get copyWith => __$ApiErrorResponseCopyWithImpl<T, _ApiErrorResponse<T>>(this, _$identity);

@override
Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
  return _$ApiErrorResponseToJson<T>(this, toJsonT);
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiErrorResponse<T>&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.code, code) || other.code == code)&&(identical(other.detail, detail) || other.detail == detail)&&const DeepCollectionEquality().equals(other.errors, _errors)&&(identical(other.traceId, traceId) || other.traceId == traceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,code,detail,const DeepCollectionEquality().hash(_errors),traceId);
}

@override
String toString() {
    return 'ApiErrorResponse<$T>(success: $success, message: $message, code: $code, detail: $detail, errors: $errors, traceId: $traceId)';
}


}

/// @nodoc
abstract mixin class _$ApiErrorResponseCopyWith<T,$Res> implements $ApiErrorResponseCopyWith<T, $Res> {
  factory _$ApiErrorResponseCopyWith(_ApiErrorResponse<T> value, $Res Function(_ApiErrorResponse<T>) _then) = __$ApiErrorResponseCopyWithImpl;
@override @useResult
$Res call({
 bool success, String? message,@JsonKey(fromJson: UtilsHelper.codeFromJson, toJson: UtilsHelper.codeToJson) OperationResultCode? code, String? detail, Map<String, List<String>>? errors, String? traceId
});




}
/// @nodoc
class __$ApiErrorResponseCopyWithImpl<T,$Res>
    implements _$ApiErrorResponseCopyWith<T, $Res> {
  __$ApiErrorResponseCopyWithImpl(this._self, this._then);

  final _ApiErrorResponse<T> _self;
  final $Res Function(_ApiErrorResponse<T>) _then;

/// Create a copy of ApiErrorResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? message = freezed,Object? code = freezed,Object? detail = freezed,Object? errors = freezed,Object? traceId = freezed,}) {
  return _then(_ApiErrorResponse<T>(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as OperationResultCode?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,errors: freezed == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>?,traceId: freezed == traceId ? _self.traceId : traceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
