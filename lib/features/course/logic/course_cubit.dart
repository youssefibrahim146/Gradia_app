import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gradia/features/course/data/repo/course_repo.dart';
import 'package:gradia/features/course/logic/course_state.dart';

class CourseCubit extends Cubit<CourseState> {
  final CourseRepo repo;

  CourseCubit({required this.repo}) : super(const CourseState.initial());

  Future<void> getCourses() async {
    emit(const CourseState.loading());

    try {
      final result = await repo.getCourse();

      emit(CourseState.success(course: result.data));
    } catch (e) {
      emit(CourseState.error(message: e.toString()));
    }
  }
}
