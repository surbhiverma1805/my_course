import 'package:my_course/exports/exports.dart';

AppBar customAppBar(
  BuildContext context, {
  String? title,
  bool? centerTitle,
  List<Widget>? actions,
  bool? isLeadingFalse,
  double? fontSize,
  Widget? titleWidget,
  Widget? leadingWidget,
  PreferredSizeWidget? bottomWidget,
  Color? bgColor,
}) {
  return AppBar(
    leading: isLeadingFalse ?? false
        ? const SizedBox.shrink()
        : leadingWidget ??
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(
                  Icons.arrow_back,
                  color: AppColors.whiteColor,
                ),
              ),
    centerTitle: centerTitle,
    backgroundColor: bgColor ?? AppColors.appDarkPurpleColor,
    title:
        titleWidget ??
        Text(
          title ?? "",
          maxLines: 2,
          softWrap: true,
          overflow: TextOverflow.ellipsis,
          style: context.getTextTheme.titleSmall?.copyWith(
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w900,
          ),
        ),
    bottom: bottomWidget,
    actions: actions,
  );
}
