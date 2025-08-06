import '../../data/entities/field_param_entity.dart';

class FieldParamModel extends FieldParamEntity {
  FieldParamModel({
    required super.paramName,
    required super.dataType,
    required super.optional,
    required super.minLength,
    required super.maxLength,
    required super.regex,
    required super.minValue,
    required super.maxValue,
    required super.visibility,
    required super.values,
  });

  factory FieldParamModel.fromJson(Map<String, dynamic> json) {
    return FieldParamModel(
      paramName: json['paramName'] ?? '',
      dataType: json['dataType'] ?? '',
      optional: json['optional']?.toString().toLowerCase() == 'true',
      minLength: json['minLength'] ?? '0' ?? 0,
      maxLength: json['maxLength'] ?? '0' ?? 0,
      regex: json['regex'] ?? '',
      minValue: json['minValue'] ?? '0' ?? 0,
      maxValue: json['maxValue'] ?? '0' ?? 0,
      visibility: json['visibility']?.toString().toLowerCase() == 'true',
      values: (json['values'] as String?)?.split(',').where((e) => e.isNotEmpty).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'paramName': paramName,
      'dataType': dataType,
      'optional': optional.toString(),
      'minLength': minLength.toString(),
      'maxLength': maxLength.toString(),
      'regex': regex,
      'minValue': minValue.toString(),
      'maxValue': maxValue.toString(),
      'visibility': visibility.toString(),
      'values': values.join(','),
    };
  }
}
