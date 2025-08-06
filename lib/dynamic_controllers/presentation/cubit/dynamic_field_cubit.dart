import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/entities/response_entity.dart';
import '../../domain/usecases/dynamic_field_usecase.dart';

part 'dynamic_field_state.dart';

class DynamicFieldCubit extends Cubit<DynamicFieldState> {
  final FetchDynamicFieldUseCase fetchDynamicFieldUseCase;

  DynamicFieldCubit(this.fetchDynamicFieldUseCase) : super(DynamicFieldInitial());

  Future<void> fetchDynamicFields() async {
    emit(DynamicFieldLoading());

    try {
      final result = await fetchDynamicFieldUseCase.getDynamicField();
      if (result != null) {
        emit(DynamicFieldLoaded(result));
      } else {
        emit(DynamicFieldError("Failed to load data"));
      }
    } catch (e) {
      emit(DynamicFieldError("Error: $e"));
    }
  }
}
