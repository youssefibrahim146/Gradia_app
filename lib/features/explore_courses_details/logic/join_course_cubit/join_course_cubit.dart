import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/explore_courses_details/data/models/explore_course_free_video_model.dart';
import 'package:gradia/features/explore_courses_details/data/repos/explore_courses_details_repo.dart';

part 'join_course_state.dart';

part 'join_course_cubit.freezed.dart';

class JoinCourseCubit extends Cubit<JoinCourseState> {
  final ExploreCoursesDetailsRepo _repo;
  final String courseId;

  JoinCourseCubit(this._repo, this.courseId) : super(JoinCourseState.initial());

  Future<void> joinCourse() async {
    emit(JoinCourseState.loading());
    ApiResult<bool> result = await _repo.joinCourse(courseId);
    result.when(
      success: (data) {
        if(data){
          emit(JoinCourseState.success());
        }else{
          emit(JoinCourseState.failure("An unexpected error occurred"));
        }
      },
      failure: (message) {
        emit(JoinCourseState.failure(message));
      },
    );
  }
}
