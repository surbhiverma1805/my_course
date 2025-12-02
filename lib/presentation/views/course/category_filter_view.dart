import 'package:my_course/exports/exports.dart';

class CategoryFilterView extends StatelessWidget {
  final SelectionBloc filteredCourseListBloc;
  final SelectionBloc selectCategoryBloc;
  final List<CourseData> courseList;
  final List<CategoryData> categories;
  final bool isSearch;
  final bool isFilter;

  const CategoryFilterView({
    super.key,
    required this.selectCategoryBloc,
    required this.filteredCourseListBloc,
    required this.courseList,
    required this.categories,
    required this.isSearch,
    required this.isFilter,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * 0.3,
      ),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              10.toSpace(),
              Container(
                height: 5,
                width: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.appDarkPurpleColor,
                ),
              ),
              10.toSpace(),
              Text(
                AppStrings.filterByCategory,
                style: context.getTextTheme.titleMedium?.copyWith(
                  color: AppColors.appDarkPurpleColor,
                  fontSize: 15,
                ),
              ),
              10.toSpace(),
              BlocBuilder(
                bloc: selectCategoryBloc,
                builder: (context, state) {
                  return Column(
                    children: [
                      DropdownButtonFormField<CategoryData>(
                        isExpanded: true,
                        isDense: true,
                        icon: Icon(
                          Icons.arrow_drop_down,
                          color: AppColors.appDarkPurpleColor,
                        ),
                        dropdownColor: AppColors.appDarkPurpleColor,
                        selectedItemBuilder: (BuildContext context) {
                          return categories.map<Widget>((CategoryData data) {
                            return Text(
                              data.name ?? "",
                              style: Theme.of(context).textTheme.titleSmall!
                                  .copyWith(
                                    color: AppColors.blackColor,
                                    fontSize: 15,
                                  ),
                            );
                          }).toList();
                        },
                        decoration: InputDecoration(
                          fillColor: AppColors.appDarkPurpleColor,
                          labelText: AppStrings.selectCategory,
                          labelStyle: const TextStyle(
                            color: AppColors.appDarkPurpleColor,
                            fontSize: 12,
                          ),
                          errorStyle: TextStyle(color: Colors.red),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: AppColors.appDarkPurpleColor,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: AppColors.appDarkPurpleColor,
                            ),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: AppColors.appDarkPurpleColor,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: AppColors.appDarkPurpleColor,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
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
                                    (option) => DropdownMenuItem(
                                      value: option,
                                      child: Text(
                                        option.name ?? "",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall!
                                            .copyWith(
                                              color: AppColors.whiteColor,
                                              fontSize: 15,
                                            ),
                                      ),
                                    ),
                                  )
                                  .toList()
                            : [],
                        onChanged: (value) {
                          if (value != null) {
                            selectCategoryBloc.add(SelectCategoryEvent(value));
                          }
                        },
                        validator: (value) {
                          if (value == null) {
                            return AppStrings.pleaseSelectACategory;
                          }
                          return null;
                        },
                      ),
                      60.toSpace(),
                      Row(
                        children: [
                          Flexible(
                            child: CustomAppButton(
                              title: AppStrings.apply,
                              onTap: () {
                                var filteredList = courseList
                                    .where(
                                      (e) =>
                                          e.categoryName?.toLowerCase() ==
                                          (state is SelectCategoryState
                                              ? state.value.name?.toLowerCase()
                                              : ""),
                                    )
                                    .toList();
                                filteredCourseListBloc.add(
                                  SelectSearchFilterCourseEvent(
                                    value: filteredList,
                                    isSearch: isSearch,
                                    isFilter: true,
                                  ),
                                );
                                Navigator.pop(context);
                              },
                            ),
                          ),
                          8.toSpace(vertically: false),
                          Flexible(
                            child: CustomAppButton(
                              title: AppStrings.reset,
                              color: AppColors.redColor,
                              onTap: () {
                                selectCategoryBloc.add(
                                  SelectBlocInitialEvent(),
                                );
                                filteredCourseListBloc.add(
                                  SelectSearchFilterCourseEvent(
                                    value: courseList,
                                    isSearch: isSearch,
                                    isFilter: false,
                                  ),
                                );
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.cancel, color: AppColors.redColor),
          ),
        ],
      ),
    );
  }
}
