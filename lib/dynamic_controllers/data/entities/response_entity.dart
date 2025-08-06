import 'field_param_entity.dart';

class ResponseEntity {
  final String statusCode;
  final String status;
  final String message;
  final List<FieldParamEntity> data;

  ResponseEntity({
    required this.statusCode,
    required this.status,
    required this.message,
    required this.data,
  });
}
