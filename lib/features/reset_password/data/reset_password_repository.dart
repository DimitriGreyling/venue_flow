import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:venue_flow_app/features/reset_password/domain/reset_password_request.dart';

import '../../../core/domain/api_response.dart';
import '../../../core/network/dio_client.dart';

part 'reset_password_repository.g.dart';

class ResetPasswordRepository {
  final Dio _dio;

  ResetPasswordRepository(this._dio);

  Future<void> resetPassword({
    required ResetPasswordRequest resetPasswordRequest,
  }) async {
    final res = await this._dio.post(
      '/auth/reset-password',
      data: resetPasswordRequest.toJson(),
    );

    final responseJson = res.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<String?>.fromJson(responseJson, (
      json,
    ) {
      return json as String?;
    });

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not process password reset.',
      );
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful invoice details.',
      );
    }

    // return response.data as bool?;
  }
}

@riverpod
ResetPasswordRepository resetPasswordRepository(Ref ref) {
  return ResetPasswordRepository(ref.watch(dioProvider));
}
