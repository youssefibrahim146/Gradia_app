part of 'course_details_cubit.dart';

@freezed
class CourseDetailsState with _$CourseDetailsState {
  const factory CourseDetailsState.loading() = loading;

  const factory CourseDetailsState.success(List<List<SectionVideoResponseModel>> videos, List<List<VideoMaterialResponseModel>> materials) = success;

  const factory CourseDetailsState.failure(String message) = failure;
}
