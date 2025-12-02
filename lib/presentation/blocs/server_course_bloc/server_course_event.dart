part of 'server_course_bloc.dart';

abstract class ServerCourseEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServerCategoriesEvent extends ServerCourseEvent {}

class ServerAddCourseEvent extends ServerCourseEvent {
  final String title;
  final String description;
  final String categoryName;
  final String categoryId;
  final String numberOfLessons;

  ServerAddCourseEvent({
    required this.title,
    required this.description,
    required this.categoryName,
    required this.categoryId,
    required this.numberOfLessons,
  });

  @override
  List<Object?> get props => [title, description, categoryName, categoryId, numberOfLessons];
}

class ServerEditCourseEvent extends ServerCourseEvent {
  final String id;
  final String title;
  final String description;
  final String categoryName;
  final String categoryId;
  final String numberOfLessons;

  ServerEditCourseEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryName,
    required this.categoryId,
    required this.numberOfLessons,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    categoryName,
    categoryId,
    numberOfLessons,
  ];
}

class ServerCoursesEvent extends ServerCourseEvent {}

class DeleteCoursesEvent extends ServerCourseEvent {
  final String id;

  DeleteCoursesEvent({required this.id});

  @override
  List<Object?> get props => [id];
}

class SyncPendingEvent extends ServerCourseEvent {}
