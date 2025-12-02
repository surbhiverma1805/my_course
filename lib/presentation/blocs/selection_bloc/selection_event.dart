part of 'selection_bloc.dart';

abstract class SelectionBlocEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SelectBlocInitialEvent extends SelectionBlocEvent {}

class SelectCategoryEvent extends SelectionBlocEvent {
  final CategoryData value;

  SelectCategoryEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class SelectSearchFilterCourseEvent extends SelectionBlocEvent {
  final List<CourseData> value;
  final bool isSearch;
  final bool isFilter;

  SelectSearchFilterCourseEvent({
    required this.value,
    this.isSearch = false,
    this.isFilter = false,
  });

  @override
  List<Object?> get props => [value, isSearch, isFilter];
}
