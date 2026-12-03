import 'package:venue_flow_app/core/converters/operation_result_converter.dart';
import 'package:venue_flow_app/core/enums/operation_result_code.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../utils/utils_helper.dart';

part 'api_error_response.freezed.dart';

part 'api_error_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class ApiErrorResponse<T> with _$ApiErrorResponse<T> {
  const factory ApiErrorResponse({
    required bool success,
    String? message,
    @JsonKey(
      fromJson: UtilsHelper.codeFromJson,
      toJson: UtilsHelper.codeToJson,
    )
    @Default(OperationResultCode.conflict)
    OperationResultCode? code,
    String? detail,
    Map<String, List<String>>? errors,
    String? traceId,
  }) = _ApiErrorResponse<T>;

  factory ApiErrorResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Object?) fromJsonT,
      ) => _$ApiErrorResponseFromJson(json, fromJsonT);
}
