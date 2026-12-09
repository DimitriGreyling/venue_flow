
import '../enums/operation_result_code.dart';

/// Provides shared utility values and helper methods used throughout the application.
///
/// This class follows the singleton pattern for consistency, while exposing
/// static members so utility functionality can be accessed without creating
/// an instance.
class UtilsHelper {
  /// Private constructor to prevent direct instantiation.
  UtilsHelper._();

  /// The single shared instance of [UtilsHelper].
  static final UtilsHelper instance = UtilsHelper._();

  /// Returns the shared [UtilsHelper] instance.
  factory UtilsHelper() => instance;

  /// Date format used when displaying dates and times throughout the application.
  ///
  /// Example: `09 Dec 2026, 14:30`
  static const String dateFormat = 'dd MMM yyyy, HH:mm';

  /// Default delay used when debouncing user input.
  ///
  /// This prevents unnecessary operations, such as API requests, from being
  /// triggered repeatedly while the user is typing.
  static const Duration debounceDuration = Duration(milliseconds: 400);

  /// Default number of records requested per page in paginated tables and lists.
  static const int pageSize = 10;

  /// Converts a JSON string into its corresponding [OperationResultCode].
  ///
  /// The comparison is case-insensitive to support API responses that use
  /// different casing conventions.
  ///
  /// Returns `null` when [json] is `null`.
  ///
  /// Throws a [FormatException] when the supplied value does not match
  /// any defined [OperationResultCode].
  static OperationResultCode? codeFromJson(String? json) {
    if (json == null) return null;

    return OperationResultCode.values.firstWhere(
          (value) => value.name.toLowerCase() == json.toLowerCase(),
      orElse: () =>
      throw FormatException('Unknown operation result code: $json'),
    );
  }

  /// Converts an [OperationResultCode] into its JSON string representation.
  ///
  /// Returns `null` when [value] is `null`.
  static String? codeToJson(OperationResultCode? value) {
    return value?.name;
  }
}
