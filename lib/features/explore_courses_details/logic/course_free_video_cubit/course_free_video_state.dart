part of 'course_free_video_cubit.dart';

@freezed
class CourseFreeVideoState with _$CourseFreeVideoState {
  const factory CourseFreeVideoState.loading() = loading;

  const factory CourseFreeVideoState.success(ExploreCourseFreeVideoModel video) = success;

  const factory CourseFreeVideoState.failure(String message) = failure;
}
