import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:venue_flow_app/core/domain/paged_response.dart';
import 'package:venue_flow_app/features/form/domain/create_form_request.dart';
import 'package:venue_flow_app/features/form/domain/create_form_response.dart';
import 'package:venue_flow_app/features/form/domain/form_list_item.dart';
import 'package:venue_flow_app/features/form/domain/form_version.dart';
import '../../../core/domain/api_response.dart';
import '../../../core/network/dio_client.dart';
import '../domain/add_form_version_request.dart';
import '../domain/form_list_id.dart';

part 'form_repository.g.dart';

class FormRepository {
  final Dio _dio;

  FormRepository(this._dio);

  Future<CreateFormResponse> createForm({
    required CreateFormRequest request,
  }) async {
    final response = await _dio.post('/forms', data: request.toJson());

    final responseJson = response.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<CreateFormResponse>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid form details response.');
        }

        return CreateFormResponse.fromJson(json);
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not add form details.',
      );
    }

    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without form details.',
      );
    }

    return data;
  }

  Future<PagedResponse<FormListId>> getForms({
    int? page = 1,
    int? pageSize = 10,
    String? searchTerm,
  }) async {
    final res = await _dio.get(
      '/forms',
      queryParameters: {
        'page': page,
        'pageSize': pageSize,
        'searchTerm': searchTerm,
      },
    );

    final responseJson = res.data as Map<String, dynamic>;

    final convertedResponse = ApiResponse<PagedResponse<FormListId>>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw FormatException(
            'Expected paginated object, received ${json.runtimeType}.',
          );
        }

        final pagedResponse = PagedResponse<FormListId>.fromJson(json, (item) {
          if (item is! Map<String, dynamic>) {
            throw FormatException(
              'Expected venue object, received ${item.runtimeType}.',
            );
          }

          return FormListId.fromJson(item);
        });

        return pagedResponse;
      },
    );

    if (!convertedResponse.success) {
      throw Exception(convertedResponse.message ?? 'Could not load forms.');
    }

    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException('Successful response contains no form data.');
    }

    return convertedResponse.data != null
        ? convertedResponse.data!
        : PagedResponse<FormListId>(
            items: [],
            page: 0,
            pageSize: 10,
            totalCount: 0,
            totalPages: 0,
          );
  }

  Future<FormListItem> getFormById({required String formId}) async {
    final res = await _dio.get('/forms/${formId}');

    // Validate the API response.
    if (res.data is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid API response: expected a JSON object.',
      );
    }

    final responseJson = res.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<FormListItem>.fromJson(responseJson, (
      json,
    ) {
      if (json is! Map<String, dynamic>) {
        throw const FormatException('Invalid form details response.');
      }

      return FormListItem.fromJson(json);
    });

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not load form details.',
      );
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without form details.',
      );
    }

    return data;
  }

  Future<List<FormVersion>> loadFormVersionsById({
    required String formId,
  }) async {
    final response = await _dio.get('/forms/$formId/versions');

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<List<FormVersion>>.fromJson(
      response.data as Map<String, dynamic>,
      (json) {
        if (json is! List<dynamic>) {
          throw const FormatException(
            'Invalid form version response: expected a list.',
          );
        }

        return json.map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Invalid form version response.');
          }

          return FormVersion.fromJson(item);
        }).toList();
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not get form version details.',
      );
    }

    return convertedResponse.data!;
  }

  ///
  /// Add a new form version to an existing form
  ///
  Future<FormVersion> addNewFormVersion({
    required String formId,
    required AddFormVersionRequest addFormVersionRequest,
  }) async {
    final response = await _dio.post(
      '/forms/$formId/form-version',
      data: addFormVersionRequest.toJson(),
    );

    final responseJson = response.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<FormVersion>.fromJson(responseJson, (
      json,
    ) {
      if (json is! Map<String, dynamic>) {
        throw const FormatException('Invalid form version details response.');
      }

      return FormVersion.fromJson(json);
    });

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not add form version details.',
      );
    }

    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without form version details.',
      );
    }

    return data;
  }

  ///
  /// Remove a selected form
  ///
  Future<String> deleteForm({required String formId}) async {
    final response = await _dio.delete('/forms/$formId');

    final responseJson = response.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<String>.fromJson(responseJson, (
      json,
    ) {
      if (json is! Map<String, dynamic>) {
        throw const FormatException('Invalid form details response.');
      }

      return json as String;
    });

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not delete form details.',
      );
    }

    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without form details.',
      );
    }

    return data;
  }
}

@riverpod
FormRepository formRepository(Ref ref) {
  final dio = ref.watch(dioProvider);
  return FormRepository(dio);
}
