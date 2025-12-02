import 'package:my_course/exports/exports.dart';

class CourseListView extends StatefulWidget {
  const CourseListView({super.key});

  @override
  State<CourseListView> createState() => _CourseListViewState();
}

class _CourseListViewState extends State<CourseListView> {
  bool isSearch = false;
  bool isFilter = false;
  final searchController = TextEditingController();

  final getServerCoursesBloc = ServerCourseBloc(
    courseRepository: CourseRepository(),
  )..add(ServerCoursesEvent());
  final filteredCourseListBloc = SelectionBloc(SelectionBlocInitialState());

  final getCategoriesBloc = ServerCourseBloc(
    courseRepository: CourseRepository(),
  )..add(ServerCategoriesEvent());
  final selectCategoryBloc = SelectionBloc(SelectionBlocInitialState());

  final List<CategoryData> categories = [];

  final List<CourseData> courseList = [];
  final List<CourseData> filteredCourseList = [];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer(
      bloc: getServerCoursesBloc,
      listener: (context, state) {
        if (state is ServerCoursesState) {
          if (courseList.isNotEmpty) {
            courseList.clear();
            filteredCourseList.clear();
          }
          courseList.addAll(state.value.data ?? []);
          filteredCourseList.addAll(state.value.data ?? []);
          filteredCourseListBloc.add(
            SelectSearchFilterCourseEvent(value: courseList, isSearch: false),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: customAppBar(
            context,
            isLeadingFalse: true,
            title: AppStrings.courseList,
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(Icons.sync),
                onPressed: () => getServerCoursesBloc.add(SyncPendingEvent()),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            shape: CircleBorder(),
            backgroundColor: AppColors.appDarkPurpleColor,
            child: Icon(Icons.add, color: AppColors.whiteColor),
            onPressed: () => Navigator.of(context).pushNamed(
              AppRoutes.addCourseView,
              arguments: AddCourseView(courseData: null),
            ),
          ),
          body: BlocConsumer(
            bloc: getServerCoursesBloc,
            listener: (context, state) {
              if (state is ServerCoursesState) {
                if (courseList.isNotEmpty) {
                  courseList.clear();
                  filteredCourseList.clear();
                }
                courseList.addAll(state.value.data ?? []);
                filteredCourseList.addAll(state.value.data ?? []);
                filteredCourseListBloc.add(
                  SelectSearchFilterCourseEvent(
                    value: courseList,
                    isSearch: false,
                  ),
                );
              }
            },
            builder: (context, state) {
              return BlocConsumer(
                bloc: filteredCourseListBloc,
                listener: (context, state) {
                  if (state is SelectSearchFilterCourseState) {
                    if (filteredCourseList.isNotEmpty) {
                      filteredCourseList.clear();
                    }
                    filteredCourseList.addAll(state.value);
                    isSearch = state.isSearch;
                    isFilter = state.isFilter;
                  }
                },
                builder: (context, state) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: Column(
                      children: [
                        if (courseList.isNotEmpty || !isSearch)
                          CustomTextField(
                            controller: searchController,
                            hintText: AppStrings.typeHereToSearch,
                            prefix: Icon(Icons.search),
                            suffix: BlocConsumer(
                              bloc: getCategoriesBloc,
                              listener: (context, state) {
                                if (state is ServerCategoriesState) {
                                  if (categories.isNotEmpty) {
                                    categories.clear();
                                  }
                                  categories.addAll(state.value.data ?? []);
                                }
                              },
                              builder: (context, state) {
                                return InkWell(
                                  onTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      builder: (context) {
                                        return CategoryFilterView(
                                          selectCategoryBloc:
                                              selectCategoryBloc,
                                          filteredCourseListBloc:
                                              filteredCourseListBloc,
                                          courseList: courseList,
                                          categories: categories,
                                          isSearch: isSearch,
                                          isFilter: isFilter,
                                        );
                                      },
                                    );
                                  },
                                  child: Icon(
                                    Icons.filter_alt_sharp,
                                    color: isFilter
                                        ? AppColors.appDarkPurpleColor
                                        : Colors.grey,
                                  ),
                                );
                              },
                            ),
                            onChanged: (val) {
                              var filteredList = courseList
                                  .where(
                                    (e) => (e.title ?? "")
                                        .toLowerCase()
                                        .contains(searchController.text),
                                  )
                                  .toList();
                              filteredCourseListBloc.add(
                                SelectSearchFilterCourseEvent(
                                  value: searchController.text.isNotEmpty
                                      ? filteredList
                                      : courseList,
                                  isSearch: true,
                                ),
                              );
                            },
                          ),
                        10.toSpace(),
                        Expanded(
                          child: filteredCourseList.isNotEmpty
                              ? ListView.separated(
                                  shrinkWrap: true,
                                  physics: BouncingScrollPhysics(),
                                  itemBuilder: (context, index) =>
                                      CourseListItem(
                                        data: filteredCourseList[index],
                                        courseBloc: getServerCoursesBloc,
                                      ),
                                  separatorBuilder: (context, index) =>
                                      5.toSpace(),
                                  itemCount: filteredCourseList.length,
                                )
                              : Center(
                                  child: Text(
                                    AppStrings.noCoursesFound,
                                    style: context.getTextTheme.titleMedium
                                        ?.copyWith(color: AppColors.blackColor),
                                  ),
                                ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
