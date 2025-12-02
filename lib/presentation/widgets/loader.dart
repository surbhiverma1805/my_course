import 'package:my_course/exports/exports.dart';


class Loader extends StatelessWidget {
  final double? size;
  const Loader({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: LoadingAnimationWidget.fourRotatingDots(
          color: AppColors.appDarkPurpleColor,
          size: size ?? 50,
        ),
      ),
    );
  }
}
