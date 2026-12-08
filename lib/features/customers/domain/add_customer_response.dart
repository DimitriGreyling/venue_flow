
import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_customer_response.freezed.dart';
part 'add_customer_response.g.dart';

@freezed
abstract class AddCustomerResponse with _$AddCustomerResponse{
  const factory AddCustomerResponse({
    required String userId,
  })=_AddCustomerResponse;

  factory AddCustomerResponse.fromJson(Map<String, dynamic> json) => _$AddCustomerResponseFromJson(json);
}