import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/explore_courses/data/model/explore_courses_model.dart';
import 'package:gradia/features/explore_courses/data/repo/explore_courses_repo.dart';

part 'explore_courses_cubit.freezed.dart';
part 'explore_courses_state.dart';

class ExploreCoursesCubit extends Cubit<ExploreCoursesState> {
  final ExploreCoursesRepo _repo;

  ExploreCoursesCubit(this._repo) : super(ExploreCoursesState.loading());

  Future<void> getCourses() async {
    ApiResult<ExploreCoursesModel> result = await _repo.getCourses();
    result.when(success: (data) => emit(ExploreCoursesState.success(data)), failure: (message) => emit(ExploreCoursesState.failure(message)));
  }
}
