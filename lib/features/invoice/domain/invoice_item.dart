// Guid Id,
//     decimal Price,
// int Quantity,
//     decimal TotalAmount,
// Guid InvoiceId

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_item.freezed.dart';

part 'invoice_item.g.dart';

@freezed
abstract class InvoiceItem with _$InvoiceItem {
  const factory InvoiceItem({
    String? id,
    double? price,
    int? quantity,
    double? totalAmount,
    String? invoiceId,
    String? description,
    String? email,
  }) = _InvoiceItem;

  factory InvoiceItem.fromJson(Map<String, dynamic> json) =>
      _$InvoiceItemFromJson(json);
}
