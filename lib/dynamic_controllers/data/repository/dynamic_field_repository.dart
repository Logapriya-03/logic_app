import '../entities/response_entity.dart';

abstract class DynamicFieldRepository {
  Future<ResponseEntity?> fetchDynamicFieldData();
}
