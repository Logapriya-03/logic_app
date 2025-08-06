import '../../data/entities/response_entity.dart';
import '../../data/repository/dynamic_field_repository.dart';

class FetchDynamicFieldUseCase{
  final DynamicFieldRepository repository;

  FetchDynamicFieldUseCase(this.repository);

  Future<ResponseEntity?> getDynamicField() {
    return repository.fetchDynamicFieldData();
  }
}