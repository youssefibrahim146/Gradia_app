part of 'explore_courses_cubit.dart';

@freezed
class ExploreCoursesState with _$ExploreCoursesState {
  const factory ExploreCoursesState.loading() = loading;

  const factory ExploreCoursesState.success(ExploreCoursesModel data) = success;

  const factory ExploreCoursesState.failure(String message) = failure;
}
