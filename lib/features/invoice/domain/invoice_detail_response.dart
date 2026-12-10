import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venue_flow_app/features/invoice/domain/invoice_item.dart';

part 'invoice_detail_response.freezed.dart';

part 'invoice_detail_response.g.dart';

@freezed
abstract class InvoiceDetailResponse with _$InvoiceDetailResponse {
  const factory InvoiceDetailResponse({
    required String id,
    required String invoiceNumber,
    required DateTime invoiceDate,
    required double totalAmount,
    required String venueId,
    required String customerId,
    String? notes,
    required DateTime createdAt,
    DateTime? updatedAt,
    required bool isDeleted,
    required String createdByUserId,
    required String updatedByUserId,
    String? invoiceStatus,
    String? email,
    String? customerEmail,
    String? sentBy,
    List<InvoiceItem>? items,
  }) = _InvoiceDetailResponse;

  factory InvoiceDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceDetailResponseFromJson(json);
}
