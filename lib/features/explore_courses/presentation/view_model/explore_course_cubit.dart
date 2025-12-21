import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/explore_courses/presentation/view_model/explore_course_state.dart';

import '../../data/repo/explore_courses_repo.dart';

class ExploreCoursesCubit extends Cubit<ExploreCoursesState> {
  final ExploreCoursesRepo repo;

  ExploreCoursesCubit({required this.repo})
      : super(const ExploreCoursesState.initial());

  Future<void> getCourses() async {
    emit(const ExploreCoursesState.loading());

    try {
      final result = await repo.getCourses();

      emit(ExploreCoursesState.success(data: result));
    } catch (e) {

        emit(ExploreCoursesState.error(message: e.toString()));

    }
  }
}