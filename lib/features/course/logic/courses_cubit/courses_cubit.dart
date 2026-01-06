import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/course/data/model/course_response_data_model.dart';
import 'package:gradia/features/course/data/repo/courses_repo.dart';

part 'courses_cubit.freezed.dart';
part 'courses_state.dart';

class CoursesCubit extends Cubit<CoursesState> {
  final CoursesRepo _repo;

  CoursesCubit(this._repo) : super(CoursesState.loading()) {
    getCourses();
  }

  Future<void> getCourses() async {
    ApiResult<CourseResponseDataModel> result = await _repo.getCourse();
    result.when(success: (courses) => emit(CoursesState.success(courses)), failure: (message) => emit(CoursesState.failure(message)));
  }
}
