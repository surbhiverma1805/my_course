import 'dart:async';

import 'package:my_course/exports/exports.dart';

part 'selection_event.dart';

part 'selection_state.dart';

class SelectionBloc extends Bloc<SelectionBlocEvent, SelectionBlocState> {
  SelectionBloc(super.initialState) {
    on(eventHandler);
  }

  FutureOr<void> eventHandler(
    SelectionBlocEvent event,
    Emitter<SelectionBlocState> emit,
  ) {
    if (event is SelectBlocInitialEvent) {
      emit(SelectionBlocInitialState());
    }
    if (event is SelectCategoryEvent) {
      emit(SelectionBlocLoadingState());
      emit(SelectCategoryState(event.value));
    }

    if (event is SelectSearchFilterCourseEvent) {
      emit(SelectionBlocLoadingState());
      emit(
        SelectSearchFilterCourseState(
          value: event.value,
          isSearch: event.isSearch,
          isFilter: event.isFilter,
        ),
      );
    }
  }
}
