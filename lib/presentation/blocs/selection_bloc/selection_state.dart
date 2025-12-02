part of 'selection_bloc.dart';

abstract class SelectionBlocState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SelectionBlocInitialState extends SelectionBlocState {
  @override
  List<Object> get props => [];
}

class SelectionBlocLoadingState extends SelectionBlocState {
  @override
  List<Object?> get props => [];
}

class SelectCategoryState extends SelectionBlocState {
  final CategoryData value;

  SelectCategoryState(this.value);

  @override
  List<Object?> get props => [];
}

class SelectSearchFilterCourseState extends SelectionBlocState {
  final List<CourseData> value;
  final bool isSearch;
  final bool isFilter;

  SelectSearchFilterCourseState({
    required this.value,
    required this.isSearch,
    required this.isFilter,
  });

  @override
  List<Object?> get props => [value, isSearch, isFilter];
}
