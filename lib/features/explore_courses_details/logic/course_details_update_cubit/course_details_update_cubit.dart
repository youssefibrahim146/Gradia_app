import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_model.dart';

class CourseDetailsUpdateCubit extends Cubit<CourseResponseDataCourseModel> {
  CourseDetailsUpdateCubit(super.course);

  void updateSection(int index) {
    List<CourseResponseDataCourseSectionModel> sections = List<CourseResponseDataCourseSectionModel>.from(state.sections);
    sections[index] = sections[index].copyWith(isSelected: !sections[index].isSelected);
    bool isAllSelected = true;
    for (int i = 0; i < sections.length; i++) {
      if (!sections[i].isSelected) {
        isAllSelected = false;
        break;
      }
    }
    emit(state.copyWith(sections: sections, isAllSelected: isAllSelected));
  }

  void selectAll() {
    final bool newValue = !state.isAllSelected;
    final sections = state.sections.map((section) => section.copyWith(isSelected: newValue)).toList();
    emit(state.copyWith(sections: sections, isAllSelected: newValue));
  }
}
