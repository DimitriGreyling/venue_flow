// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_detail_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvoiceDetailResponse {

 String get id; String get invoiceNumber; DateTime get invoiceDate; double get totalAmount; String get venueId; String get customerId; String? get notes; DateTime get createdAt; DateTime? get updatedAt; bool get isDeleted; String get createdByUserId; String get updatedByUserId; String? get invoiceStatus; String? get email; String? get customerEmail; String? get sentBy; List<InvoiceItem>? get items;
/// Create a copy of InvoiceDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceDetailResponseCopyWith<InvoiceDetailResponse> get copyWith => _$InvoiceDetailResponseCopyWithImpl<InvoiceDetailResponse>(this as InvoiceDetailResponse, _$identity);

  /// Serializes this InvoiceDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InvoiceDetailResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceDetailResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.invoiceNumber, _this.invoiceNumber) || other.invoiceNumber == _this.invoiceNumber)&&(identical(other.invoiceDate, _this.invoiceDate) || other.invoiceDate == _this.invoiceDate)&&(identical(other.totalAmount, _this.totalAmount) || other.totalAmount == _this.totalAmount)&&(identical(other.venueId, _this.venueId) || other.venueId == _this.venueId)&&(identical(other.customerId, _this.customerId) || other.customerId == _this.customerId)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.isDeleted, _this.isDeleted) || other.isDeleted == _this.isDeleted)&&(identical(other.createdByUserId, _this.createdByUserId) || other.createdByUserId == _this.createdByUserId)&&(identical(other.updatedByUserId, _this.updatedByUserId) || other.updatedByUserId == _this.updatedByUserId)&&(identical(other.invoiceStatus, _this.invoiceStatus) || other.invoiceStatus == _this.invoiceStatus)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.customerEmail, _this.customerEmail) || other.customerEmail == _this.customerEmail)&&(identical(other.sentBy, _this.sentBy) || other.sentBy == _this.sentBy)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InvoiceDetailResponse;
  return Object.hash(runtimeType,_this.id,_this.invoiceNumber,_this.invoiceDate,_this.totalAmount,_this.venueId,_this.customerId,_this.notes,_this.createdAt,_this.updatedAt,_this.isDeleted,_this.createdByUserId,_this.updatedByUserId,_this.invoiceStatus,_this.email,_this.customerEmail,_this.sentBy,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as InvoiceDetailResponse;
  return 'InvoiceDetailResponse(id: ${_this.id}, invoiceNumber: ${_this.invoiceNumber}, invoiceDate: ${_this.invoiceDate}, totalAmount: ${_this.totalAmount}, venueId: ${_this.venueId}, customerId: ${_this.customerId}, notes: ${_this.notes}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, isDeleted: ${_this.isDeleted}, createdByUserId: ${_this.createdByUserId}, updatedByUserId: ${_this.updatedByUserId}, invoiceStatus: ${_this.invoiceStatus}, email: ${_this.email}, customerEmail: ${_this.customerEmail}, sentBy: ${_this.sentBy}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $InvoiceDetailResponseCopyWith<$Res>  {
  factory $InvoiceDetailResponseCopyWith(InvoiceDetailResponse value, $Res Function(InvoiceDetailResponse) _then) = _$InvoiceDetailResponseCopyWithImpl;
@useResult
$Res call({
 String id, String invoiceNumber, DateTime invoiceDate, double totalAmount, String venueId, String customerId, String? notes, DateTime createdAt, DateTime? updatedAt, bool isDeleted, String createdByUserId, String updatedByUserId, String? invoiceStatus, String? email, String? customerEmail, String? sentBy, List<InvoiceItem>? items
});




}
/// @nodoc
class _$InvoiceDetailResponseCopyWithImpl<$Res>
    implements $InvoiceDetailResponseCopyWith<$Res> {
  _$InvoiceDetailResponseCopyWithImpl(this._self, this._then);

  final InvoiceDetailResponse _self;
  final $Res Function(InvoiceDetailResponse) _then;

/// Create a copy of InvoiceDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? invoiceNumber = null,Object? invoiceDate = null,Object? totalAmount = null,Object? venueId = null,Object? customerId = null,Object? notes = freezed,Object? createdAt = null,Object? updatedAt = freezed,Object? isDeleted = null,Object? createdByUserId = null,Object? updatedByUserId = null,Object? invoiceStatus = freezed,Object? email = freezed,Object? customerEmail = freezed,Object? sentBy = freezed,Object? items = freezed,}) {
  return _then(InvoiceDetailResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,invoiceDate: null == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdByUserId: null == createdByUserId ? _self.createdByUserId : createdByUserId // ignore: cast_nullable_to_non_nullable
as String,updatedByUserId: null == updatedByUserId ? _self.updatedByUserId : updatedByUserId // ignore: cast_nullable_to_non_nullable
as String,invoiceStatus: freezed == invoiceStatus ? _self.invoiceStatus : invoiceStatus // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,customerEmail: freezed == customerEmail ? _self.customerEmail : customerEmail // ignore: cast_nullable_to_non_nullable
as String?,sentBy: freezed == sentBy ? _self.sentBy : sentBy // ignore: cast_nullable_to_non_nullable
as String?,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<InvoiceItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvoiceDetailResponse].
extension InvoiceDetailResponsePatterns on InvoiceDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String invoiceNumber,  DateTime invoiceDate,  double totalAmount,  String venueId,  String customerId,  String? notes,  DateTime createdAt,  DateTime? updatedAt,  bool isDeleted,  String createdByUserId,  String updatedByUserId,  String? invoiceStatus,  String? email,  String? customerEmail,  String? sentBy,  List<InvoiceItem>? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceDetailResponse() when $default != null:
return $default(_that.id,_that.invoiceNumber,_that.invoiceDate,_that.totalAmount,_that.venueId,_that.customerId,_that.notes,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.createdByUserId,_that.updatedByUserId,_that.invoiceStatus,_that.email,_that.customerEmail,_that.sentBy,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String invoiceNumber,  DateTime invoiceDate,  double totalAmount,  String venueId,  String customerId,  String? notes,  DateTime createdAt,  DateTime? updatedAt,  bool isDeleted,  String createdByUserId,  String updatedByUserId,  String? invoiceStatus,  String? email,  String? customerEmail,  String? sentBy,  List<InvoiceItem>? items)  $default,) {final _that = this;
switch (_that) {
case _InvoiceDetailResponse():
return $default(_that.id,_that.invoiceNumber,_that.invoiceDate,_that.totalAmount,_that.venueId,_that.customerId,_that.notes,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.createdByUserId,_that.updatedByUserId,_that.invoiceStatus,_that.email,_that.customerEmail,_that.sentBy,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String invoiceNumber,  DateTime invoiceDate,  double totalAmount,  String venueId,  String customerId,  String? notes,  DateTime createdAt,  DateTime? updatedAt,  bool isDeleted,  String createdByUserId,  String updatedByUserId,  String? invoiceStatus,  String? email,  String? customerEmail,  String? sentBy,  List<InvoiceItem>? items)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceDetailResponse() when $default != null:
return $default(_that.id,_that.invoiceNumber,_that.invoiceDate,_that.totalAmount,_that.venueId,_that.customerId,_that.notes,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.createdByUserId,_that.updatedByUserId,_that.invoiceStatus,_that.email,_that.customerEmail,_that.sentBy,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceDetailResponse implements InvoiceDetailResponse {
  const _InvoiceDetailResponse({required this.id, required this.invoiceNumber, required this.invoiceDate, required this.totalAmount, required this.venueId, required this.customerId, this.notes, required this.createdAt, this.updatedAt, required this.isDeleted, required this.createdByUserId, required this.updatedByUserId, this.invoiceStatus, this.email, this.customerEmail, this.sentBy,  List<InvoiceItem>? items}): _items = items;
  factory _InvoiceDetailResponse.fromJson(Map<String, dynamic> json) => _$InvoiceDetailResponseFromJson(json);

@override final  String id;
@override final  String invoiceNumber;
@override final  DateTime invoiceDate;
@override final  double totalAmount;
@override final  String venueId;
@override final  String customerId;
@override final  String? notes;
@override final  DateTime createdAt;
@override final  DateTime? updatedAt;
@override final  bool isDeleted;
@override final  String createdByUserId;
@override final  String updatedByUserId;
@override final  String? invoiceStatus;
@override final  String? email;
@override final  String? customerEmail;
@override final  String? sentBy;
 final  List<InvoiceItem>? _items;
@override List<InvoiceItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of InvoiceDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceDetailResponseCopyWith<_InvoiceDetailResponse> get copyWith => __$InvoiceDetailResponseCopyWithImpl<_InvoiceDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceDetailResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.invoiceDate, invoiceDate) || other.invoiceDate == invoiceDate)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.venueId, venueId) || other.venueId == venueId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdByUserId, createdByUserId) || other.createdByUserId == createdByUserId)&&(identical(other.updatedByUserId, updatedByUserId) || other.updatedByUserId == updatedByUserId)&&(identical(other.invoiceStatus, invoiceStatus) || other.invoiceStatus == invoiceStatus)&&(identical(other.email, email) || other.email == email)&&(identical(other.customerEmail, customerEmail) || other.customerEmail == customerEmail)&&(identical(other.sentBy, sentBy) || other.sentBy == sentBy)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,invoiceNumber,invoiceDate,totalAmount,venueId,customerId,notes,createdAt,updatedAt,isDeleted,createdByUserId,updatedByUserId,invoiceStatus,email,customerEmail,sentBy,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'InvoiceDetailResponse(id: $id, invoiceNumber: $invoiceNumber, invoiceDate: $invoiceDate, totalAmount: $totalAmount, venueId: $venueId, customerId: $customerId, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, createdByUserId: $createdByUserId, updatedByUserId: $updatedByUserId, invoiceStatus: $invoiceStatus, email: $email, customerEmail: $customerEmail, sentBy: $sentBy, items: $items)';
}


}

/// @nodoc
abstract mixin class _$InvoiceDetailResponseCopyWith<$Res> implements $InvoiceDetailResponseCopyWith<$Res> {
  factory _$InvoiceDetailResponseCopyWith(_InvoiceDetailResponse value, $Res Function(_InvoiceDetailResponse) _then) = __$InvoiceDetailResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String invoiceNumber, DateTime invoiceDate, double totalAmount, String venueId, String customerId, String? notes, DateTime createdAt, DateTime? updatedAt, bool isDeleted, String createdByUserId, String updatedByUserId, String? invoiceStatus, String? email, String? customerEmail, String? sentBy, List<InvoiceItem>? items
});




}
/// @nodoc
class __$InvoiceDetailResponseCopyWithImpl<$Res>
    implements _$InvoiceDetailResponseCopyWith<$Res> {
  __$InvoiceDetailResponseCopyWithImpl(this._self, this._then);

  final _InvoiceDetailResponse _self;
  final $Res Function(_InvoiceDetailResponse) _then;

/// Create a copy of InvoiceDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? invoiceNumber = null,Object? invoiceDate = null,Object? totalAmount = null,Object? venueId = null,Object? customerId = null,Object? notes = freezed,Object? createdAt = null,Object? updatedAt = freezed,Object? isDeleted = null,Object? createdByUserId = null,Object? updatedByUserId = null,Object? invoiceStatus = freezed,Object? email = freezed,Object? customerEmail = freezed,Object? sentBy = freezed,Object? items = freezed,}) {
  return _then(_InvoiceDetailResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,invoiceDate: null == invoiceDate ? _self.invoiceDate : invoiceDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,venueId: null == venueId ? _self.venueId : venueId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdByUserId: null == createdByUserId ? _self.createdByUserId : createdByUserId // ignore: cast_nullable_to_non_nullable
as String,updatedByUserId: null == updatedByUserId ? _self.updatedByUserId : updatedByUserId // ignore: cast_nullable_to_non_nullable
as String,invoiceStatus: freezed == invoiceStatus ? _self.invoiceStatus : invoiceStatus // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,customerEmail: freezed == customerEmail ? _self.customerEmail : customerEmail // ignore: cast_nullable_to_non_nullable
as String?,sentBy: freezed == sentBy ? _self.sentBy : sentBy // ignore: cast_nullable_to_non_nullable
as String?,items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<InvoiceItem>?,
  ));
}


}

// dart format on
