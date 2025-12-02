import 'package:my_course/data/local_db/local_db_helper.dart';
import 'package:my_course/exports/exports.dart';

class CourseRepository extends CourseService {
  final ApiClient apiClient = ApiClient();
  final LocalDbHelper local = LocalDbHelper.instance;

  @override
  Future<CategoryResponse> getCategories() async {
    var response = await apiClient.getMethod(
      url: "${ApiConstants.baseUrl}${ApiConstants.getCategories}",
    );
    return CategoryResponse.fromJson(response);
  }

  @override
  Future<CoursesResponse> getCourses() async {
    var response = await apiClient.getMethod(
      url: "${ApiConstants.baseUrl}${ApiConstants.getCourse}",
    );

    return CoursesResponse.fromJson(response);
  }

  @override
  Future<AddCoursesResponse> addCourse({
    required String id,
    required String title,
    required String description,
    required String categoryName,
    required String categoryId,
    required int lessons,
    required int score,
  }) async {
    var body = {
      "id": id,
      "title": title,
      "description": description,
      "category_name": categoryName,
      "category_id": categoryId,
      "lessons": lessons,
      "score": score,
    };
    debugPrint('add category body -> $body');
    var response = await apiClient.postMethod(
      url: "${ApiConstants.baseUrl}${ApiConstants.getCourse}",
      body: body,
    );
    return AddCoursesResponse.fromJson(response);
  }

  @override
  Future<AddCoursesResponse> editCourse({
    required String id,
    required String title,
    required String description,
    required String categoryName,
    required String categoryId,
    required int lessons,
    required int score,
  }) async {
    var body = {
      "id": id,
      "title": title,
      "description": description,
      "category_name": categoryName,
      "category_id": categoryId,
      "lessons": lessons,
      "score": score,
    };
    var response = await apiClient.putMethod(
      url: "${ApiConstants.baseUrl}${ApiConstants.getCourse}",
      body: body,
      queryParamValue: id,
    );
    return AddCoursesResponse.fromJson(response);
  }

  @override
  Future<AddCoursesResponse> deleteCourse({required String id}) async {
    var response = await apiClient.deleteMethod(
      url: "${ApiConstants.baseUrl}${ApiConstants.getCourse}",
      queryParamValue: id,
    );
    return AddCoursesResponse.fromJson(response);
  }

  // -------- LOCAL methods (mirror) ----------
  Future<void> saveCategoriesLocal(List<Map<String, dynamic>> cats) async {
    await local.clearCategories();
    await local.insertCategories(cats);
  }

  Future<List<Map<String, dynamic>>> getCategoriesLocal() async {
    return await local.getCategories();
  }

  Future<void> saveCoursesLocal(List<Map<String, dynamic>> courses) async {
    // mark synced
    final list = courses.map((c) => {...c, 'isSynced': 1}).toList();
    await local.clearCourses();
    await local.insertOrReplaceCourses(list);
  }

  Future<List<Map<String, dynamic>>> getCoursesLocal() async {
    return await local.getAllCourses();
  }

  Future<void> addCourseLocal(
    Map<String, dynamic> course, {
    bool markSynced = false,
  }) async {
    final toInsert = {...course, 'isSynced': markSynced ? 1 : 0};
    await local.insertCourse(toInsert);
  }

  Future<void> updateCourseLocal(
    String id,
    Map<String, dynamic> values, {
    bool markSynced = false,
  }) async {
    final updateValues = {...values, 'isSynced': markSynced ? 1 : 0};
    await local.updateCourse(id, updateValues);
  }

  Future<void> deleteCourseLocal(String id) async {
    await local.deleteCourse(id);
  }

  // -------- PENDING queue helpers ----------
  Future<void> addPendingAction(
    String action,
    Map<String, dynamic> payload,
  ) async {
    await local.addPending(action, payload);
  }

  Future<List<Map<String, dynamic>>> getPendingActions() async {
    return await local.getPending();
  }

  Future<void> removePending(int pendingId) async {
    await local.deletePending(pendingId);
  }
}
