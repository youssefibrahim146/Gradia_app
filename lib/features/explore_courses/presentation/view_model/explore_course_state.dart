import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/model/explore_courses_model.dart';

part 'explore_course_state.freezed.dart';

@freezed
class ExploreCoursesState with _$ExploreCoursesState {
  const factory ExploreCoursesState.initial() = _Initial;

  const factory ExploreCoursesState.loading() = _Loading;

  const factory ExploreCoursesState.success({
    required ExploreCoursesModel data,
  }) = _Success;

  const factory ExploreCoursesState.error({
    required String message,
  }) = _Error;
}