import '../enums/operation_result_code.dart';

class UtilsHelper {
  // Private constructor
  UtilsHelper._();

  // Single instance
  static final UtilsHelper instance = UtilsHelper._();

  // Factory constructor
  factory UtilsHelper() => instance;


  ///
  /// DateFormat(
  ///                                         'dd MM yyyy, HH:mm a',
  ///                                       ).format(invoice.invoiceDate),
  static String get dateFormat => 'dd MMM yyyy, HH:mm';

  static OperationResultCode? codeFromJson(String? json) {
    if (json == null) return null;

    return OperationResultCode.values.firstWhere(
      (value) => value.name.toLowerCase() == json.toLowerCase(),
      orElse: () =>
          throw FormatException('Unknown operation result code: $json'),
    );
  }

  static String? codeToJson(OperationResultCode? value) {
    return value?.name;
  }
}
