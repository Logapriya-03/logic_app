import 'package:flutter_bloc/flutter_bloc.dart';
import 'data_state.dart';

class DataCubit extends Cubit<DataState> {
  DataCubit() : super(DataInitial());

  Future<void> fetchData() async {
    emit(DataLoading());
    try {
      await Future.delayed(Duration(seconds: 2)); // Simulate API call

      final List<String> result = ["John", "Jane", "Alice", "Bob"];

      if (result.isEmpty) {
        emit(DataEmpty());
      } else {
        emit(DataLoaded(result));
      }
    } catch (e) {
      emit(DataError("Something went wrong"));
    }
  }
}
