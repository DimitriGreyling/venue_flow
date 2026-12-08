import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:venue_flow_app/core/domain/api_response.dart';
import 'package:venue_flow_app/core/domain/response_object.dart';
import '../../../core/network/dio_client.dart';
import '../domain/login_request.dart';
import '../domain/login_response.dart';

part 'auth_repository.g.dart';

class AuthRepository {
  AuthRepository(this._dio);

  final Dio _dio;

  Future<LoginResponse?> login(LoginRequest request) async {
    final res = await _dio.post('/auth/login', data: request.toJson());

    final convertedResponse = ApiResponse<LoginResponse>.fromJson(
      res.data as Map<String, dynamic>,
      (json) => LoginResponse.fromJson(json as Map<String, dynamic>),
    );

    if (!convertedResponse.success || convertedResponse.data == null) {
      throw Exception(convertedResponse.message ?? 'Authentication failed.');
    }

    return convertedResponse.data;
  }

  Future<ResponseObject<String?>> sendResetPasswordEmail({
    required String email,
  }) async {
    final res = await _dio.post(
      '/auth/reset-password-email',
      data: {'email': email},
    );

    final convertedResponse = ApiResponse<String?>.fromJson(
      res.data as Map<String, dynamic>,
      (json) => json as String?,
    );

    if (!convertedResponse.success || convertedResponse.data == null) {
      throw Exception(
        convertedResponse.message ??
            'Could not send reset email password. Please try again.',
      );
    }

    return ResponseObject<String?>.fromJson(
      res.data,
      (json) => json as String?,
    );
  }
}

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepository(ref.watch(dioProvider));
}
