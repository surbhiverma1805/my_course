import "package:my_course/exports/exports.dart";

Future<bool?> showDeleteConfirmation(BuildContext context, {required void Function() onCancel, required void Function() onDelete}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false, // user must tap a button
    builder: (context) {
      return AlertDialog(
        backgroundColor: AppColors.whiteColor,
        title:  Text("Delete Course",
          style: context.getTextTheme.titleMedium?.copyWith(
            color: AppColors.appDarkPurpleColor,
          ),
        ),
        content: Text("Are you sure you want to delete this course?",
          style: context.getTextTheme.titleSmall?.copyWith(
            color: AppColors.blackColor,
            fontSize: 12,
          ),
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
            child: Text("Cancel",
              style: context.getTextTheme.titleSmall?.copyWith(
              color: AppColors.whiteColor,
            ),
            ),
            onPressed: () => onCancel(),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child:  Text("Delete",
              style: context.getTextTheme.titleSmall?.copyWith(
                color: AppColors.whiteColor,
              ),),
            onPressed: () => onDelete(),
          ),
        ],
      );
    },
  );
}

