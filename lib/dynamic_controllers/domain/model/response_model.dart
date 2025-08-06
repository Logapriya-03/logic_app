import '../../data/entities/response_entity.dart';
import 'field_param_model.dart';

class ResponseModel extends ResponseEntity {
  ResponseModel({
    required super.statusCode,
    required super.status,
    required super.message,
    required List<FieldParamModel> super.data,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(
      statusCode: json['statusCode'] ?? '',
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>)
          .map((e) => FieldParamModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'status': status,
      'message': message,
      'data': data.map((e) => (e as FieldParamModel).toJson()).toList(),
    };
  }
}
