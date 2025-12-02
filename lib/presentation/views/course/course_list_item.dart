import 'package:my_course/exports/exports.dart';
import 'package:my_course/presentation/widgets/show_delete_confirmation_dialog.dart';

class CourseListItem extends StatelessWidget {
  final CourseData? data;
  final ServerCourseBloc courseBloc;

  CourseListItem({super.key, this.data, required this.courseBloc});

  final updateCourseBloc = ServerCourseBloc(
    courseRepository: CourseRepository(),
  );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer(
      bloc: updateCourseBloc,
      listener: (context, state) {
        if (state is ServerAddCourseState) {
          courseBloc.add(ServerCoursesEvent());
        }

        if (state is ServerCourseDeleteState) {
          courseBloc.add(ServerCoursesEvent());
        }
      },
      builder: (context, state) {
        return Card(
          // color: AppColors.appDarkPurpleColor,
          color: Colors.white70,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left side (text)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        data?.title ?? "",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.appDarkPurpleColor,
                        ),
                      ),

                      6.toSpace(),

                      // Description
                      Text(
                        data?.description ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.blackColor,
                          fontSize: 14,
                        ),
                      ),

                      10.toSpace(),

                      // Category
                      Row(
                        children: [
                          const Icon(
                            Icons.category,
                            size: 16,
                            color: AppColors.blackColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "Category: ${data?.categoryName}",
                            style: TextStyle(color: AppColors.blackColor),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      // Score
                      Row(
                        children: [
                          const Icon(Icons.star, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            "${data?.score}%",
                            style: TextStyle(
                              color: AppColors.appDarkPurpleColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // RIGHT SIDE ACTION BUTTONS
                state is ServerCourseLoadingState
                    ? const CircularProgressIndicator(
                        color: AppColors.appDarkPurpleColor,
                      )
                    : Column(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.green),
                            onPressed: () {
                              Navigator.of(context).pushNamed(
                                AppRoutes.addCourseView,
                                arguments: AddCourseView(courseData: data),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              showDeleteConfirmation(
                                context,
                                onCancel: () => Navigator.pop(context, false),
                                onDelete: () => updateCourseBloc.add(
                                  DeleteCoursesEvent(
                                    id: (data?.id ?? "").toString(),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}
