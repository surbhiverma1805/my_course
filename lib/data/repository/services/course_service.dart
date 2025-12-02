import 'package:my_course/exports/exports.dart';

abstract class CourseService {
  Future<CategoryResponse> getCategories();

  Future<CoursesResponse> getCourses();

  Future<AddCoursesResponse> addCourse({
    required String id,
    required String title,
    required String description,
    required String categoryName,
    required String categoryId,
    required int lessons,
    required int score,
  });

  Future<AddCoursesResponse> editCourse({
    required String id,
    required String title,
    required String description,
    required String categoryName,
    required String categoryId,
    required int lessons,
    required int score,
  });

  Future<AddCoursesResponse> deleteCourse({
    required String id,
  });
}
