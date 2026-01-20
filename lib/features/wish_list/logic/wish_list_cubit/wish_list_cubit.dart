import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/wish_list/data/repos/wish_list_repo.dart';

part 'wish_list_cubit.freezed.dart';
part 'wish_list_state.dart';

class WishListCubit extends Cubit<WishListState> {
  final WishListRepo _repo;

  WishListCubit(this._repo) : super(WishListState.loading()) {
    getWishList();
  }

  void getWishList() async {
    ApiResult<List<CourseResponseDataCourseModel>> result = await _repo.getWishListCourses();
    result.when(success: (courses) => emit(WishListState.success(courses)), failure: (message) => emit(WishListState.failure(message)));
  }

  void deleteCourse(String courseId) {
    state.whenOrNull(
      success: (courses) {
        final updatedList = List<CourseResponseDataCourseModel>.from(courses)..removeWhere((course) => course.id == courseId);
        HiveHelper.removeFromCart(courseId);
        emit(WishListState.success(updatedList));
      },
    );
  }
}
