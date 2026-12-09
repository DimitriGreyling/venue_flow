import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:venue_flow_app/features/customers/domain/add_customer_response.dart';
import 'package:venue_flow_app/features/customers/domain/member_response.dart';
import 'package:venue_flow_app/features/customers/domain/link_customer_to_org.dart';
import 'package:venue_flow_app/features/customers/domain/register_customer.dart';
import '../../../core/domain/api_response.dart';
import '../../../core/domain/paged_response.dart';
import '../../../core/network/dio_client.dart';
import '../domain/customer.dart';
import '../domain/update_customer.dart';

part 'customer_repository.g.dart';

class CustomerRepository {
  CustomerRepository(this._dio);

  final Dio _dio;

  /// Search customers using a search term
  Future<List<Customer>> searchCustomers({required String searchTerm}) async {
    final response = await _dio.get(
      '/organizations/members/search',
      queryParameters: {'searchTerm': searchTerm},
    );

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<List<Customer>>.fromJson(
      response.data as Map<String, dynamic>,
      (json) {
        if (json is! List<dynamic>) {
          throw const FormatException(
            'Invalid customers response: expected a list.',
          );
        }

        return json.map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Invalid customer response.');
          }

          return Customer.fromJson(item);
        }).toList();
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not get customers details.',
      );
    }

    return convertedResponse.data!;
  }

  ///
  ///Get List of memebers for a organization
  ///Method takes in page and pageSize
  ///
  Future<PagedResponse<MemberResponse>> getMembersForOrg({
    int page = 1,
    int pageSize = 20,
    String? searchTerm,
  }) async {
    final res = await _dio.get(
      '/organizations/members',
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
        ApiResponse<PagedResponse<MemberResponse>>.fromJson(responseJson, (
          json,
        ) {
          if (json is! Map<String, dynamic>) {
            throw FormatException(
              'Expected paginated object, received ${json.runtimeType}.',
            );
          }

          final pagedResponse = PagedResponse<MemberResponse>.fromJson(json, (
            item,
          ) {
            if (item is! Map<String, dynamic>) {
              throw FormatException(
                'Expected venue object, received ${item.runtimeType}.',
              );
            }

            return MemberResponse.fromJson(item);
          });

          return pagedResponse;
        });

    if (!convertedResponse.success) {
      throw Exception(convertedResponse.message ?? 'Could not load customers.');
    }

    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'Successful response contains no customer data.',
      );
    }

    return convertedResponse.data != null
        ? convertedResponse.data!
        : PagedResponse<MemberResponse>(
            items: [],
            page: 0,
            pageSize: 10,
            totalCount: 0,
            totalPages: 0,
          );
  }

  ///Get customer details by ID
  Future<Customer> getMemberDetailsById(String userId) async {
    final res = await _dio.get(
      '/organizations/members/member',
      queryParameters: {'id': userId},
    );
    // Validate the API response.
    if (res.data is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid API response: expected a JSON object.',
      );
    }

    final responseJson = res.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<Customer>.fromJson(responseJson, (
      json,
    ) {
      if (json is! Map<String, dynamic>) {
        throw const FormatException('Invalid customer details response.');
      }

      return Customer.fromJson(json);
    });

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not load customer details.',
      );
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without customer details.',
      );
    }

    return data;
  }

  ///Post call for adding a customer that already exist in the system
  Future<AddCustomerResponse> registerCustomer(
    RegisterCustomer customer,
  ) async {
    final response = await _dio.post(
      '/organizations/members/register',
      data: customer.toJson(),
    );

    final responseJson = response.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<AddCustomerResponse>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid customer details response.');
        }

        return AddCustomerResponse.fromJson(json);
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not add customer details.',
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
  ///Post call for registering a new customer that does not exist in the system
  ///
  Future<Customer> linkCustomer(LinkCustomerToOrg linkCustomerToOrg) async {
    final response = await _dio.post(
      '/organizations/members/link',
      data: linkCustomerToOrg.toJson(),
    );

    final responseJson = response.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<Customer>.fromJson(responseJson, (
      json,
    ) {
      if (json is! Map<String, dynamic>) {
        throw const FormatException('Invalid customer details response.');
      }

      return Customer.fromJson(json);
    });

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not add customer details.',
      );
    }

    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without customer details.',
      );
    }

    return data;
  }

  ///
  ///Remove Customer from Organization
  ///
  Future<void> removeCustomer(String userId) async {
    final response = await _dio.delete('/organizations/members/$userId');

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to remove customer');
    }
  }

  ///
  /// Update customer details
  ///
  ///
  Future<void> updateCustomerDetails(UpdateCustomer customer) async {
    final response = await _dio.put(
      '/organizations/members/update/${customer.userId}',
      data: customer.toJson(),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to update customer details');
    }
  }
}

// 1. Change function name to match your preferred provider name (e.g., customerRepository)
// 2. Return the instantiated repository directly
@riverpod
CustomerRepository customerRepository(Ref ref) {
  return CustomerRepository(ref.watch(dioProvider));
}
