part of 'join_course_cubit.dart';

@freezed
class JoinCourseState with _$JoinCourseState {
  const factory JoinCourseState.initial() = initial;

  const factory JoinCourseState.loading() = loading;

  const factory JoinCourseState.success() = success;

  const factory JoinCourseState.failure(String message) = failure;
}
