part of 'dynamic_field_cubit.dart';

abstract class DynamicFieldState {}

class DynamicFieldInitial extends DynamicFieldState {}

class DynamicFieldLoading extends DynamicFieldState {}

class DynamicFieldLoaded extends DynamicFieldState {
  final ResponseEntity response;

  DynamicFieldLoaded(this.response);
}

class DynamicFieldError extends DynamicFieldState {
  final String message;

  DynamicFieldError(this.message);
}
