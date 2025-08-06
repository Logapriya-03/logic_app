class FieldParamEntity {
  final String paramName;
  final String dataType;
  final bool optional;
  final String minLength;
  final String maxLength;
  final String regex;
  final String minValue;
  final String maxValue;
  final bool visibility;
  final List<String> values;

  FieldParamEntity({
    required this.paramName,
    required this.dataType,
    required this.optional,
    required this.minLength,
    required this.maxLength,
    required this.regex,
    required this.minValue,
    required this.maxValue,
    required this.visibility,
    required this.values,
  });
}
