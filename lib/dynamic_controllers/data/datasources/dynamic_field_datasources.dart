import 'dart:convert';

import '../../domain/model/response_model.dart';
import 'package:http/http.dart' as http;


abstract class DynamicFieldDatasource {
  Future<ResponseModel?> fetchDynamicFieldData();
}

class DynamicFieldDatasourceImpl extends DynamicFieldDatasource{
  @override
  Future<ResponseModel?> fetchDynamicFieldData() async {
    final String apiUrl = 'https://onboardstorageaccount1.blob.core.windows.net/superappjson/AppFiles/API/BBPS/Task/dynamic.json';
    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        return ResponseModel.fromJson(result);
      } else {
        return null;
      }
    } catch (e) {
      print('Error in fetchDynamicFieldData: $e');
      return null;
    }
  }
  }

