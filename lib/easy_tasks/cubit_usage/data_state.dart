abstract class DataState {}

class DataInitial extends DataState {}

class DataLoading extends DataState {}

class DataLoaded extends DataState {
  final List<String> items;
  DataLoaded(this.items);
}

class DataEmpty extends DataState {}

class DataError extends DataState {
  final String message;
  DataError(this.message);
}
