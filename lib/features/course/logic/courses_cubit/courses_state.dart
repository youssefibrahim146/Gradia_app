part of 'courses_cubit.dart';

@freezed
class CoursesState with _$CoursesState {
  const factory CoursesState.loading() = loading;

  const factory CoursesState.success(CourseResponseDataModel myCourses) = success;

  const factory CoursesState.failure(String message) = failure;
}
