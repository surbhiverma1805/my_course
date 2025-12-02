import 'package:my_course/exports/exports.dart';
import 'package:my_course/presentation/widgets/status_dialog.dart';

class AddCourseView extends StatelessWidget {
  final CourseData? courseData;

  AddCourseView({super.key, this.courseData});

  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final categoryController = TextEditingController();
  final numberOfLessonController = TextEditingController();

  final List<CategoryData> categories = [];

  final getCategoriesBloc = ServerCourseBloc(
    courseRepository: CourseRepository(),
  )
    ..add(ServerCategoriesEvent());

  final addEditCourseBloc = ServerCourseBloc(
      courseRepository: CourseRepository());
  final selectCategoryBloc = SelectionBloc(SelectionBlocInitialState());

  void update() {
    if (courseData != null) {
      titleController.text = courseData?.title ?? "";
      descriptionController.text = courseData?.description ?? "";
      categoryController.text = courseData?.categoryName ?? "";
      numberOfLessonController.text = (courseData?.lessons ?? "0").toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Update values when editing
    update();
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: customAppBar(context, title: courseData != null
          ? AppStrings.updateCourse
          : AppStrings.addCourse),
      body: BlocConsumer(
        bloc: addEditCourseBloc,
        listener: (context, state) {
          if (state is ServerAddCourseState) {
            if (state.value.code == 200) {
              showStatusDialog(
                  context,
                  status: DialogStatus.success,
                  title: '',
                  message: "Success",
                  onTap: () {
                    Navigator.of(
                      context,
                    ).pushReplacementNamed(AppRoutes.courseListView);
                  });
            } else {
              showStatusDialog(
                  context,
                  status: DialogStatus.failure,
                  title: '',
                  message: state.value.message ?? "Failed",
                  onTap: () {
                    Navigator.pop(context);
                  });
            }
          }

          if (state is ServerCourseErrorState) {
            showStatusDialog(
                context,
                status: DialogStatus.failure,
                title: '',
                message: state.errorMessage,
                onTap: () {
                  Navigator.pop(context);
                });
          }
        },
        builder: (context, state) {
          return ModalProgressHUD(
            progressIndicator: const Loader(),
            inAsyncCall: state is ServerCourseLoadingState,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          10.toSpace(),
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.appDarkPurpleColor,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.menu_book_sharp,
                              color: AppColors.whiteColor,
                              size: 50,
                            ),
                          ),
                          10.toSpace(),
                          CustomTextField(
                            controller: titleController,
                            hintText: AppStrings.enterTitle,
                            labelText: AppStrings.title,
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.text,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.pleaseEnterTitle;
                              }
                              return null;
                            },
                          ),
                          10.toSpace(),
                          CustomTextField(
                            controller: descriptionController,
                            hintText: AppStrings.enterDescription,
                            labelText: AppStrings.description,
                            maxLines: 5,
                            minLines: 1,
                            textAlign: TextAlign.start,
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.text,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.pleaseEnterDescription;
                              }
                              return null;
                            },
                          ),
                          10.toSpace(),
                          BlocConsumer(
                            bloc: getCategoriesBloc,
                            listener: (context, state) {
                              debugPrint("state is $state");
                              if (state is ServerCategoriesState) {
                                debugPrint(
                                  "categories : ${state.value.data?.length}",
                                );
                                if (categories.isNotEmpty) {
                                  categories.clear();
                                }
                                categories.addAll(state.value.data ?? []);
                                if (courseData != null) {
                                  var data = categories.firstWhere((e) {
                                    debugPrint("fetching category data ${e
                                        .id} == ${courseData?.categoryId}");
                                    return e.id == courseData?.categoryId;
                                  });
                                  selectCategoryBloc.add(
                                      SelectCategoryEvent(data));
                                }
                              }
                            },
                            builder: (context, state) {
                              return Stack(
                                children: [
                                  BlocBuilder(
                                    bloc: selectCategoryBloc,
                                    builder: (context, state) {
                                      return DropdownButtonFormField<
                                          CategoryData>(
                                        isExpanded: true,
                                        isDense: true,
                                        icon: Icon(
                                          Icons.arrow_drop_down,
                                          color: AppColors.appDarkPurpleColor,
                                        ),
                                        dropdownColor: AppColors
                                            .appDarkPurpleColor,
                                        selectedItemBuilder: (
                                            BuildContext context) {
                                          return categories.map<Widget>((
                                              CategoryData data,) {
                                            return Text(
                                              data.name ?? "",
                                              style: Theme
                                                  .of(context)
                                                  .textTheme
                                                  .titleSmall!
                                                  .copyWith(
                                                color: AppColors.blackColor,
                                                fontSize: 15,
                                              ),
                                            );
                                          }).toList();
                                        },
                                        decoration: InputDecoration(
                                          fillColor: AppColors
                                              .appDarkPurpleColor,
                                          labelText: AppStrings.selectCategory,
                                          labelStyle: const TextStyle(
                                            color: AppColors.appDarkPurpleColor,
                                            fontSize: 12,
                                          ),
                                          errorStyle: TextStyle(
                                              color: Colors.red),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                10),
                                            borderSide: const BorderSide(
                                              color: AppColors
                                                  .appDarkPurpleColor,
                                            ),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                10),
                                            borderSide: const BorderSide(
                                              color: AppColors
                                                  .appDarkPurpleColor,
                                            ),
                                          ),
                                          disabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                10),
                                            borderSide: const BorderSide(
                                              color: AppColors
                                                  .appDarkPurpleColor,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                10),
                                            borderSide: const BorderSide(
                                              color: AppColors
                                                  .appDarkPurpleColor,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                10),
                                            borderSide: const BorderSide(
                                              color: AppColors.redColor,
                                            ),
                                          ),
                                        ),
                                        initialValue: state is SelectCategoryState
                                            ? state.value
                                            : null,
                                        items: categories.isNotEmpty
                                            ? categories
                                            .map(
                                              (option) =>
                                              DropdownMenuItem(
                                                value: option,
                                                child: Text(
                                                  option.name ?? "",
                                                  style: Theme
                                                      .of(context)
                                                      .textTheme
                                                      .titleSmall!
                                                      .copyWith(
                                                    color: AppColors
                                                        .whiteColor,
                                                    fontSize: 15,
                                                  ),
                                                ),
                                              ),
                                        )
                                            .toList()
                                            : [],
                                        onChanged: (value) {
                                          if (value != null) {
                                            selectCategoryBloc.add(
                                              SelectCategoryEvent(value),
                                            );
                                          }
                                          // setState(() {
                                          //   _selectedValue = value;
                                          // });
                                        },
                                        validator: (value) {
                                          if (value == null) {
                                            return AppStrings
                                                .pleaseSelectACategory;
                                          }
                                          return null;
                                        },
                                      );
                                    },
                                  ),
                                  if (state is ServerCourseLoadingState) Loader(),
                                ],
                              );
                            },
                          ),
                          10.toSpace(),
                          CustomTextField(
                            controller: numberOfLessonController,
                            hintText: AppStrings.enterNumberOfLessons,
                            labelText: AppStrings.numberOfLessons,
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.text,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.pleaseEnterNumberOfLessons;
                              } else if ((int.tryParse(value) ?? 0) <= 0) {
                                return AppStrings
                                    .pleaseEnterValidNumberOfLessons;
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                10.toSpace(),
                BlocBuilder(
                  bloc: selectCategoryBloc,
                  builder: (context, state) {
                    return CustomAppButton(
                      title: courseData != null
                          ? AppStrings.update
                          : AppStrings.add,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          courseData != null
                          ? addEditCourseBloc.add(
                            ServerEditCourseEvent(
                              id: courseData?.id ?? "",
                              title: titleController.text,
                              description: descriptionController.text,
                              categoryName: state is SelectCategoryState
                                  ? state.value.name ?? ""
                                  : "",
                              categoryId: state is SelectCategoryState
                                  ? state.value.id ?? ""
                                  : "",
                              numberOfLessons: numberOfLessonController.text,
                            ),
                          )
                          : addEditCourseBloc.add(
                            ServerAddCourseEvent(
                              title: titleController.text,
                              description: descriptionController.text,
                              categoryName: state is SelectCategoryState
                                  ? state.value.name ?? ""
                                  : "",
                              categoryId: state is SelectCategoryState
                                  ? state.value.id ?? ""
                                  : "",
                              numberOfLessons: numberOfLessonController.text,
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
                15.toSpace(),
              ],
            ),
          );
        },
      ),
    );
  }
}
