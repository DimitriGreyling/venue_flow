import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:venue_flow_app/core/domain/paged_response.dart';
import 'package:venue_flow_app/features/invoice/domain/add_invoice_request.dart';
import 'package:venue_flow_app/features/invoice/domain/invoice_detail_response.dart';
import 'package:venue_flow_app/features/invoice/domain/invoice_number_reservation_response.dart';
import 'package:venue_flow_app/features/invoice/domain/list_invoice_response.dart';
import 'package:venue_flow_app/features/invoice/domain/update_invoice_request.dart';
import '../../../core/domain/api_response.dart';
import '../../../core/network/dio_client.dart';

part 'invoice_repository.g.dart';

class InvoiceRepository {
  InvoiceRepository(this._dio);

  final Dio _dio;

  ///
  /// List all the invoices for a organization , using paging
  /// Returns a list of IDs and pagination information
  ///
  Future<PagedResponse<ListInvoiceResponse>> getInvoicesForOrganization({
    required int page,
    required int pageSize,
  }) async {
    final res = await _dio.get(
      '/invoices',
      queryParameters: {'page': page, 'pageSize': pageSize},
    );

    final responseJson = res.data as Map<String, dynamic>;

    final convertedResponse =
        ApiResponse<PagedResponse<ListInvoiceResponse>>.fromJson(responseJson, (
          json,
        ) {
          if (json is! Map<String, dynamic>) {
            throw FormatException(
              'Expected paginated object, received ${json.runtimeType}.',
            );
          }

          final pagedResponse = PagedResponse<ListInvoiceResponse>.fromJson(
            json,
            (item) {
              if (item is! Map<String, dynamic>) {
                throw FormatException(
                  'Expected invoice object, received ${item.runtimeType}.',
                );
              }

              return ListInvoiceResponse.fromJson(item);
            },
          );

          return pagedResponse;
        });

    if (!convertedResponse.success) {
      throw Exception(convertedResponse.message ?? 'Could not load invoices.');
    }

    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'Successful response contains no invoice data.',
      );
    }

    return convertedResponse.data != null
        ? convertedResponse.data!
        : PagedResponse<ListInvoiceResponse>(
            items: [],
            page: 0,
            pageSize: 10,
            totalCount: 0,
            totalPages: 0,
          );
  }

  ///
  /// Get all information of the invoice
  ///
  Future<InvoiceDetailResponse> getInvoiceDetail({
    required String invoiceId,
  }) async {
    final res = await _dio.get('/invoices/$invoiceId');

    final responseJson = res.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<InvoiceDetailResponse>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid invoice details response.');
        }

        return InvoiceDetailResponse.fromJson(json);
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not load invoice details.',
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

  ///
  /// Reservation invoice number for current invoice
  ///
  Future<InvoiceNumberReservationResponse> getInvoiceReservation() async {
    final res = await _dio.post('/invoices/reservations');

    final responseJson = res.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse =
        ApiResponse<InvoiceNumberReservationResponse>.fromJson(responseJson, (
          json,
        ) {
          if (json is! Map<String, dynamic>) {
            throw const FormatException(
              'Invalid invoice number reservation response.',
            );
          }

          return InvoiceNumberReservationResponse.fromJson(json);
        });

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ??
            'Could not load invoice number reservation details.',
      );
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without invoice number reservation details.',
      );
    }

    return data;
  }

  ///
  /// Create invoice
  ///
  Future<InvoiceDetailResponse> createInvoice({
    required AddInvoiceRequest addInvoiceRequest,
    required String reservationId,
  }) async {
    final res = await _dio.post(
      '/invoices/$reservationId',
      data: addInvoiceRequest.toJson(),
    );

    final responseJson = res.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<InvoiceDetailResponse>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid invoice details response.');
        }

        return InvoiceDetailResponse.fromJson(json);
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not load invoice details.',
      );
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful invoice details.',
      );
    }

    return data;
  }

  ///
  /// Update invoice
  ///
  Future<InvoiceDetailResponse> updateInvoice({
    required String invoiceId,
    required UpdateInvoiceRequest request,
  }) async {
    final res = await _dio.put('/invoices/$invoiceId', data: request.toJson());

    final responseJson = res.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<InvoiceDetailResponse>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid invoice details response.');
        }

        return InvoiceDetailResponse.fromJson(json);
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not update invoice details.',
      );
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful invoice details.',
      );
    }

    return data;
  }

  ///
  /// Remove invoice
  ///
  Future<String?> removeInvoice({required String invoiceId}) async {
    final res = await _dio.delete('/invoices/$invoiceId');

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
        convertedResponse.message ?? 'Could not load invoice details.',
      );
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    return data;
  }
}

@riverpod
InvoiceRepository invoiceRepository(Ref ref) {
  return InvoiceRepository(ref.watch(dioProvider));
}
