import '../../data/datasources/dynamic_field_datasources.dart';
import '../../data/entities/response_entity.dart';
import '../../data/repository/dynamic_field_repository.dart';

class DynamicFieldRepositoryImpl implements DynamicFieldRepository {
  final DynamicFieldDatasource datasource;

  DynamicFieldRepositoryImpl(this.datasource);

  @override
  Future<ResponseEntity?> fetchDynamicFieldData() async {
    final result = await datasource.fetchDynamicFieldData();
    return result;
  }
}
