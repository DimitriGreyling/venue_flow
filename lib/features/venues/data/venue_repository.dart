import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:venue_flow_app/core/domain/api_response.dart';
import 'package:venue_flow_app/core/domain/paged_response.dart';
import 'package:venue_flow_app/features/venues/domain/create_venue_request.dart';
import 'package:venue_flow_app/features/venues/domain/update_venue_request.dart';
import 'package:venue_flow_app/features/venues/domain/venue_id_response.dart';
import 'package:venue_flow_app/features/venues/domain/venue_search_response.dart';
import '../../../core/network/dio_client.dart';
import '../domain/venue.dart';
import '../domain/venue_response.dart';

part 'venue_repository.g.dart';

class VenueRepository {
  VenueRepository(this._dio);

  final Dio _dio;

  Future<List<Venue>> getVenues() async {
    final response = await _dio.get('/venues');

    // Validate the API response.
    if (response.data is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid API response: expected a JSON object.',
      );
    }

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<List<Venue>>.fromJson(
      response.data as Map<String, dynamic>,
      (json) {
        if (json is! List<dynamic>) {
          throw const FormatException(
            'Invalid venues response: expected a list.',
          );
        }

        return json.map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Invalid venue item response.');
          }

          return Venue.fromJson(item);
        }).toList();
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(convertedResponse.message ?? 'Could not load venues.');
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without venue data.',
      );
    }

    return data;
  }

  Future<List<VenueSearchResponse>> searchVenues({
    required String searchTerm,
  }) async {
    final response = await _dio.get(
      '/venues/search',
      queryParameters: {'searchTerm': searchTerm},
    );

    // Validate the API response.
    if (response.data is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid API response: expected a JSON object.',
      );
    }

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<List<VenueSearchResponse>>.fromJson(
      response.data as Map<String, dynamic>,
          (json) {
        if (json is! List<dynamic>) {
          throw const FormatException(
            'Invalid venues response: expected a list.',
          );
        }

        return json.map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Invalid venue item response.');
          }

          return VenueSearchResponse.fromJson(item);
        }).toList();
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(convertedResponse.message ?? 'Could not load venues.');
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without venue data.',
      );
    }

    return data;
  }

  ///
  /// Get Venues for an organization
  ///
  Future<PagedResponse<VenueIdResponse>> getVenuesForOrganization({
    int? page = 1,
    int? pageSize = 10,
    String? searchTerm,
  }) async {
    try {
      final res = await _dio.get(
        '/venues/venues',
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          'searchTerm': searchTerm,
        },
      );

      if (res.data is! Map<String, dynamic>) {
        throw const FormatException(
          'Invalid API response: expected a JSON object.',
        );
      }

      final responseJson = res.data as Map<String, dynamic>;

      final convertedResponse =
          ApiResponse<PagedResponse<VenueIdResponse>>.fromJson(responseJson, (
            json,
          ) {
            if (json is! Map<String, dynamic>) {
              throw FormatException(
                'Expected paginated object, received ${json.runtimeType}.',
              );
            }

            final pagedResponse = PagedResponse<VenueIdResponse>.fromJson(
              json,
              (item) {
                if (item is! Map<String, dynamic>) {
                  throw FormatException(
                    'Expected venue object, received ${item.runtimeType}.',
                  );
                }

                return VenueIdResponse.fromJson(item);
              },
            );

            return pagedResponse;
          });

      if (!convertedResponse.success) {
        throw Exception(convertedResponse.message ?? 'Could not load venues.');
      }

      final data = convertedResponse.data;

      if (data == null) {
        throw const FormatException(
          'Successful response contains no venue data.',
        );
      }

      return data;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  ///
  /// Get Venues details by id
  ///
  Future<VenueResponse> getVenueDetailsById({required String venueId}) async {
    try {
      final res = await _dio.get('/venues/$venueId');

      // Validate the API response.
      if (res.data is! Map<String, dynamic>) {
        throw const FormatException(
          'Invalid API response: expected a JSON object.',
        );
      }

      final responseJson = res.data as Map<String, dynamic>;

      // Deserialize the generic API response.
      final convertedResponse = ApiResponse<VenueResponse>.fromJson(
        responseJson,
        (json) {
          if (json is! Map<String, dynamic>) {
            throw const FormatException('Invalid venue details response.');
          }

          return VenueResponse.fromJson(json);
        },
      );

      // Validate the API operation result.
      if (!convertedResponse.success) {
        throw Exception(
          convertedResponse.message ?? 'Could not load venue details.',
        );
      }

      // Ensure the response contains data.
      final data = convertedResponse.data;

      if (data == null) {
        throw const FormatException(
          'The API returned a successful response without venue details.',
        );
      }

      return data;
    } catch (ex, stacktrace) {
      rethrow;
    }
  }

  ///
  /// Get Venues details by id
  ///
  Future<VenueResponse> updateVenueDetails({
    required UpdateVenueRequest request,
  }) async {
    final response = await _dio.put(
      '/venues/${request.id}',
      data: request.toJson(),
    );

    final responseJson = response.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<VenueResponse>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid venue details response.');
        }

        return VenueResponse.fromJson(json);
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not update venue details.',
      );
    }

    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without venue details.',
      );
    }

    return data;
  }

  ///
  /// Add a new Venue
  ///
  Future<VenueResponse> addVenue({required CreateVenueRequest request}) async {
    final response = await _dio.post('/venues', data: request.toJson());

    final responseJson = response.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<VenueResponse>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid venue details response.');
        }

        return VenueResponse.fromJson(json);
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not update venue details.',
      );
    }

    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without venue details.',
      );
    }

    return data;
  }

  ///
  /// Remove a Venue
  ///
  Future<VenueResponse?> removeVenue({required String venueId}) async {
    final response = await _dio.delete('/venues/$venueId');

    final responseJson = response.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<VenueResponse>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid venue details response.');
        }

        return VenueResponse.fromJson(json);
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not update venue details.',
      );
    }

    final data = convertedResponse.data;

    if (data == null) {
      return null;
    }

    return data;
  }
}

@riverpod
VenueRepository venueRepository(Ref ref) {
  return VenueRepository(ref.watch(dioProvider));
}
