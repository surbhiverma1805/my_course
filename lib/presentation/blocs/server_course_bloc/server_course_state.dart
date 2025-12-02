part of 'server_course_bloc.dart';

abstract class ServerCourseState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServerCourseInitialState extends ServerCourseState {}

class ServerCourseLoadingState extends ServerCourseState {}

class ServerCourseErrorState extends ServerCourseState {
  final String errorMessage;

  ServerCourseErrorState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

class ServerCategoriesState extends ServerCourseState {
  final CategoryResponse value;

  ServerCategoriesState({required this.value});

  @override
  List<Object?> get props => [value];
}

class ServerCoursesState extends ServerCourseState {
  final CoursesResponse value;

  ServerCoursesState({required this.value});

  @override
  List<Object?> get props => [value];
}

class ServerAddCourseState extends ServerCourseState {
  final AddCoursesResponse value;

  ServerAddCourseState({required this.value});

  @override
  List<Object?> get props => [value];
}

class ServerCourseDeleteState extends ServerCourseState {
  final AddCoursesResponse value;

  ServerCourseDeleteState({required this.value});

  @override
  List<Object?> get props => [value];
}

class SyncInProgress extends ServerCourseState {}

class SyncDone extends ServerCourseState {}
