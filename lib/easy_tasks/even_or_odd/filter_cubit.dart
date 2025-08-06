import 'package:flutter_bloc/flutter_bloc.dart';

enum FilterType { all, odd, even }

class FilterCubit extends Cubit<FilterState> {
  FilterCubit() : super(FilterState.initial());

  void applyFilter(FilterType type) {
    Set<int> all = Set.from(List.generate(20, (index) => index + 1));

    Set<int> odd = all.where((n) => n % 2 != 0).toSet();
    Set<int> even = all.where((n) => n % 2 == 0).toSet();

    switch (type) {
      case FilterType.odd:
        emit(FilterState(type, odd));
        break;
      case FilterType.even:
        emit(FilterState(type, even));
        break;
      case FilterType.all:
      emit(FilterState(type, all));
    }
  }
}

class FilterState {
  final FilterType selected;
  final Set<int> numbers;

  FilterState(this.selected, this.numbers);

  factory FilterState.initial() => FilterState(FilterType.all, Set.from(List.generate(20, (index) => index + 1)));
}
