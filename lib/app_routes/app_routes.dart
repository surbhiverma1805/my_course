// Contains all the routes for navigation

import 'package:my_course/exports/exports.dart';

class AppRoutes {
  static const String initialRoute = "/";
  static const String courseListView = "/course_list_view";
  static const String addCourseView = "/add_course_view";
  static const String courseDetailView = "/course_detail_view";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case initialRoute:
        return SlideRightRoute(page: SplashView(), settings: settings);
      case addCourseView:
        var args = settings.arguments as AddCourseView;
        return SlideRightRoute(
          page: AddCourseView(courseData: args.courseData),
          settings: settings,
        );
      case courseListView:
        return SlideRightRoute(page: CourseListView(), settings: settings);
      default:
        return SlideRightRoute(page: SplashView(), settings: settings);
    }
  }
}
