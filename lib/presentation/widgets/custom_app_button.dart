import 'package:my_course/exports/exports.dart';

class CustomAppButton extends StatelessWidget {
  const CustomAppButton({
    super.key,
    required this.title,
    this.onTap,
    this.color,
    this.width,
    this.height,
    this.textStyle,
    this.maxWidth,
    this.fontSize,
    this.borderRadius,
  });

  final String title;
  final void Function()? onTap;
  final Color? color;
  final double? width;
  final double? height;
  final TextStyle? textStyle;
  final double? maxWidth;
  final double? fontSize;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width ?? 236,
        height: height ?? 54,
        decoration: BoxDecoration(
          borderRadius: borderRadius ?? BorderRadius.circular(7),
          color: color ?? AppColors.appDarkPurpleColor,
        ),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style:
                textStyle ??
                TextStyle(
                  fontSize: fontSize ?? 18,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
          ),
        ),
      ),
    );
  }
}
