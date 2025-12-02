import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:my_course/data/local_db/local_db_helper.dart';
import 'package:my_course/exports/exports.dart';

part 'server_course_event.dart';

part 'server_course_state.dart';

class ServerCourseBloc extends Bloc<ServerCourseEvent, ServerCourseState> {
  final CourseRepository courseRepository;

  final LocalDbHelper localDbHelper = LocalDbHelper.instance;

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connSub;

  ServerCourseBloc({required this.courseRepository})
    : super(ServerCourseInitialState()) {
    on<ServerCategoriesEvent>(_onGetCategoriesEvent);
    on<ServerAddCourseEvent>(_onAddCourseEvent);
    on<ServerEditCourseEvent>(_onServerEditCourseEvent);
    on<ServerCoursesEvent>(_onGetCoursesEvent);
    on<DeleteCoursesEvent>(_onDeleteCourseEvent);
    on<SyncPendingEvent>(_onSyncPending);
    //on<DeleteCoursesEvent>(_onDeleteCourseEvent);

    // optional: auto-sync when connection restored
    _connSub = _connectivity.onConnectivityChanged.listen((event) {
      if (event.contains(ConnectivityResult.none)) {
        /// add(SyncPendingEvent());
      }
    });
  }

  Future<bool> _isOnline() async {
    try {
      // ... inside a function or method
      var connectivityResult = await (Connectivity().checkConnectivity());
      bool isNetworkAvailable = true;
      if (connectivityResult.contains(ConnectivityResult.wifi)) {
        // Connected to Wi-Fi
        isNetworkAvailable = true;
      } else if (connectivityResult.contains(ConnectivityResult.mobile)) {
        // Connected to mobile data
        isNetworkAvailable = true;
      } else if (connectivityResult.contains(ConnectivityResult.none)) {
        // No network connection
        isNetworkAvailable = false;
      }
      return isNetworkAvailable;
    } catch (_) {
      return false;
    }
  }

  FutureOr<void> _onGetCategoriesEvent(
    ServerCategoriesEvent event,
    Emitter<ServerCourseState> emit,
  ) async {
    try {
      final online = await _isOnline();
      if (online) {
        var response = await courseRepository.getCategories();
        List<Map<String, dynamic>> mapList =
            response.data?.map((category) => category.toJson()).toList() ?? [];
        await courseRepository.saveCategoriesLocal(mapList);
        emit(ServerCategoriesState(value: response));
      } else {
        final localResp = await courseRepository.getCategoriesLocal();
        List<CategoryData>? categoryList = localResp
            .map((map) => CategoryData.fromJson(map))
            .toList();
        emit(
          ServerCategoriesState(
            value: CategoryResponse(
              code: 200,
              message: "Category list fetched successfully",
              data: categoryList,
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        ServerCourseErrorState(
          e is ApiException ? e.message ?? "Server error" : e.toString(),
        ),
      );
    }
  }

  FutureOr<void> _onAddCourseEvent(
    ServerAddCourseEvent event,
    Emitter<ServerCourseState> emit,
  ) async {
    try {
      emit(ServerCourseLoadingState());
      final online = await _isOnline();
      int lessons = int.tryParse(event.numberOfLessons) ?? 0;
      int score = event.title.length * lessons;
      CourseData courseData = CourseData(
        id: RandomIdExtension.generate(),
        title: event.title,
        description: event.description,
        categoryName: event.categoryName,
        categoryId: event.categoryId,
        lessons: lessons,
        score: score,
      );
      if (online) {
        var response = await courseRepository.addCourse(
          id: RandomIdExtension.generate(),
          title: event.title,
          description: event.description,
          categoryName: event.categoryName,
          categoryId: event.categoryId,
          lessons: lessons,
          score: score,
        );
        // save server item locally as synced
        await courseRepository.addCourseLocal({
          ...courseData.toJson(),
          'isSynced': 1,
        }, markSynced: true);
        var courseList = await courseRepository.getCoursesLocal();
        debugPrint("course list len local -> ${courseList.length}");
        emit(ServerAddCourseState(value: response));
      } else {
        // offline: give local temp id and save, push pending
        final localId = DateTime.now().millisecondsSinceEpoch.toString();
        final localCourse = {...courseData.toJson(), 'id': localId};
        await courseRepository.addCourseLocal(localCourse, markSynced: false);
        await courseRepository.addPendingAction('add', localCourse);
        emit(
          ServerAddCourseState(
            value: AddCoursesResponse(
              code: 200,
              message: "Course added successfully",
              data: courseData,
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        ServerCourseErrorState(
          e is ApiException ? e.message ?? "Server error" : e.toString(),
        ),
      );
    }
  }

  FutureOr<void> _onServerEditCourseEvent(
    ServerEditCourseEvent event,
    Emitter<ServerCourseState> emit,
  ) async {
    try {
      emit(ServerCourseLoadingState());
      final online = await _isOnline();
      int lessons = int.tryParse(event.numberOfLessons) ?? 0;
      int score = event.title.length * lessons;
      CourseData courseData = CourseData(
        id: event.id,
        title: event.title,
        description: event.description,
        categoryName: event.categoryName,
        lessons: lessons,
        score: score,
      );
      if (online) {
        var response = await courseRepository.editCourse(
          id: event.id,
          title: event.title,
          description: event.description,
          categoryName: event.categoryName,
          categoryId: event.categoryId,
          lessons: lessons,
          score: score,
        );
        // edt server item locally as synced
        await courseRepository.updateCourseLocal(
          event.id,
          courseData.toJson(),
          markSynced: true,
        );

        emit(ServerAddCourseState(value: response));
      } else {
        await courseRepository.updateCourseLocal(
          event.id,
          courseData.toJson(),
          markSynced: false,
        );
        await courseRepository.addPendingAction('edit', {
          'id': event.id,
          ...courseData.toJson(),
        });
        emit(
          ServerAddCourseState(
            value: AddCoursesResponse(
              code: 200,
              message: "Course edited successfully",
              data: courseData,
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        ServerCourseErrorState(
          e is ApiException ? e.message ?? "Server error" : e.toString(),
        ),
      );
    }
  }

  FutureOr<void> _onGetCoursesEvent(
    ServerCoursesEvent event,
    Emitter<ServerCourseState> emit,
  ) async {
    try {
      emit(ServerCourseLoadingState());
      final online = await _isOnline();
      if (online) {
        var response = await courseRepository.getCourses();

        List<Map<String, dynamic>> mapList =
            response.data?.map((course) => course.toJson()).toList() ?? [];

        await courseRepository.saveCoursesLocal(mapList);
        var courseList = await courseRepository.getCoursesLocal();
        debugPrint("course list len local -> ${courseList.length}");
        emit(ServerCoursesState(value: response));
      } else {
        final courses = await courseRepository.getCoursesLocal();
        List<CourseData>? courseList = courses
            .map((map) => CourseData.fromJson(map))
            .toList();
        emit(
          ServerCoursesState(
            value: CoursesResponse(
              code: 200,
              message: "Course list fetched successfully",
              data: courseList,
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        ServerCourseErrorState(
          e is ApiException ? e.message ?? "Server error" : e.toString(),
        ),
      );
    }
  }

  FutureOr<void> _onDeleteCourseEvent(
    DeleteCoursesEvent event,
    Emitter<ServerCourseState> emit,
  ) async {
    try {
      emit(ServerCourseLoadingState());
      final online = await _isOnline();
      if (online) {
        var response = await courseRepository.deleteCourse(id: event.id);
        await courseRepository.deleteCourseLocal(event.id);

        emit(ServerCourseDeleteState(value: response));
      } else {
        await courseRepository.deleteCourseLocal(event.id);
        await courseRepository.addPendingAction('delete', {'id': event.id});
        emit(
          ServerCourseDeleteState(
            value: AddCoursesResponse(
              code: 200,
              message: "Course deleted successfully",
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        ServerCourseErrorState(
          e is ApiException ? e.message ?? "Server error" : e.toString(),
        ),
      );
    }
  }

  Future<void> _onSyncPending(SyncPendingEvent e, Emitter emit) async {
    emit(SyncInProgress());
    try {
      final pending = await courseRepository.getPendingActions();
      for (final job in pending) {
        final pid = job['id'] as int;
        final action = job['action'] as String;
        final payload = job['payload'] as Map<String, dynamic>;
        final courseData = CourseData.fromJson(payload);

        if (action == 'add') {
          // send to server
          final serverItem = await courseRepository.addCourse(
            id: courseData.id ?? "",
            title: courseData.title ?? "",
            description: courseData.description ?? "",
            categoryName: courseData.categoryName ?? "",
            categoryId: courseData.categoryId ?? "",
            lessons: courseData.lessons ?? 0,
            score: courseData.score ?? 0,
          );
          // update local item: replace temp id with server id
          await courseRepository.deleteCourseLocal(
            payload['id'],
          ); // remove temp
          await courseRepository.addCourseLocal({
            ...serverItem.data!.toJson(),
            'isSynced': 1,
          }, markSynced: true);
        } else if (action == 'edit') {
          await courseRepository.editCourse(
            id: courseData.id ?? "",
            title: courseData.title ?? "",
            description: courseData.description ?? "",
            categoryName: courseData.categoryName ?? "",
            categoryId: courseData.categoryId ?? "",
            lessons: courseData.lessons ?? 0,
            score: courseData.score ?? 0,);
          await courseRepository.updateCourseLocal(
            payload['id'],
            payload,
            markSynced: true,
          );
        } else if (action == 'delete') {
          await courseRepository.deleteCourse(id: courseData.id ?? "");
          await courseRepository.deleteCourseLocal(payload['id']);
        }

        await courseRepository.removePending(pid);
      }
      // Refresh local store from server
      final server = await courseRepository.getCourses();
      List<Map<String, dynamic>> mapList =
          server.data?.map((course) => course.toJson()).toList() ?? [];
      await courseRepository.saveCoursesLocal(mapList);
      emit(SyncDone());
    } catch (err) {
      emit(ServerCourseErrorState(err.toString()));
    }
  }

  @override
  Future<void> close() {
    _connSub?.cancel();
    return super.close();
  }
}
