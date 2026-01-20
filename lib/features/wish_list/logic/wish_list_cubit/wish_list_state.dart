part of 'wish_list_cubit.dart';

@freezed
class WishListState with _$WishListState {
  const factory WishListState.loading() = loading;

  const factory WishListState.success(List<CourseResponseDataCourseModel> courses) = success;

  const factory WishListState.failure(String message) = failure;
}
