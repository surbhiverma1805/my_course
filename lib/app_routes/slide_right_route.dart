import 'package:my_course/exports/exports.dart';

class SlideRightRoute extends PageRouteBuilder {
  final Widget page;
  @override
  RouteSettings settings;

  SlideRightRoute({required this.page, required this.settings})
    : super(
        settings: settings,
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) => page,
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) => SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, -1),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
      );
}
