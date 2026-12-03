// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApiErrorResponse<T> _$ApiErrorResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _ApiErrorResponse<T>(
  success: json['success'] as bool,
  message: json['message'] as String?,
  code: json['code'] == null
      ? OperationResultCode.conflict
      : UtilsHelper.codeFromJson(json['code'] as String?),
  detail: json['detail'] as String?,
  errors: (json['errors'] as Map<String, dynamic>?)?.map(
    (k, e) =>
        MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
  ),
  traceId: json['traceId'] as String?,
);

Map<String, dynamic> _$ApiErrorResponseToJson<T>(
  _ApiErrorResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'code': UtilsHelper.codeToJson(instance.code),
  'detail': instance.detail,
  'errors': instance.errors,
  'traceId': instance.traceId,
};
