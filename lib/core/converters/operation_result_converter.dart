import 'package:json_annotation/json_annotation.dart';

class OperationResultConverter<T extends Enum>
    implements JsonConverter<T?, String?> {
  const OperationResultConverter(this.values);

  final List<T> values;

  @override
  T? fromJson(String? json) {

    if (json == null) return null;

    return values.firstWhere(
          (value) => value.name.toLowerCase() == json.toLowerCase(),
      orElse: () => throw FormatException(
        'Unknown ${T.toString()} value: $json',
      ),
    );
  }

  @override
  String? toJson(T? object) => object?.name;
}