
import 'package:venue_flow_app/core/enums/operation_result_code.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../utils/utils_helper.dart';


part 'api_response.freezed.dart';
part 'api_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class ApiResponse<T> with _$ApiResponse<T> {
  factory ApiResponse({
    T? data,
    required bool success,
    String? message,

    @JsonKey(
      fromJson: UtilsHelper.codeFromJson,
      toJson: UtilsHelper.codeToJson,
    )
    @Default(OperationResultCode.conflict)
    OperationResultCode? code,
  }) = _ApiResponse<T>;

  factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Object?) fromJsonT,
      ) => _$ApiResponseFromJson(json, fromJsonT);
}
