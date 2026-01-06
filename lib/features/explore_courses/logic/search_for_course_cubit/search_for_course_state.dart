part of 'search_for_course_cubit.dart';

@freezed
class SearchForCourseState with _$SearchForCourseState {
  const factory SearchForCourseState.initial() = initial;

  const factory SearchForCourseState.loading() = loading;

  const factory SearchForCourseState.success(ExploreCoursesResponseModel courses) = success;

  const factory SearchForCourseState.failure(String message) = failure;
}
