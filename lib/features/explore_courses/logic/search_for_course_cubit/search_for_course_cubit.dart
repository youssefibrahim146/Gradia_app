import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/shared/models/cart_courses_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/explore_courses/data/model/explore_courses_model.dart';
import 'package:gradia/features/explore_courses/data/repo/explore_courses_repo.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_localized_name_model.dart';

part 'search_for_course_cubit.freezed.dart';
part 'search_for_course_state.dart';

class SearchForCourseCubit extends Cubit<SearchForCourseState> {
  final ExploreCoursesRepo _repo;

  SearchForCourseCubit(this._repo) : super(SearchForCourseState.initial());

  Future<void> getCourses(String value) async {
    if (value.isNotEmpty) {
      emit(SearchForCourseState.loading());
      ApiResult<ExploreCoursesResponseModel> result = await _repo.searchForCourse(value);
      result.when(
        success: (data) {
          ExploreCoursesResponseModel syncedData = data.copyWith(
            data: data.data.map((course) {
              bool isInCart = HiveHelper.cart.courses.where((item) => item.id == course.id && item.code == course.code).toList().isNotEmpty;
              return course.copyWith(addedToCart: isInCart);
            }).toList(),
          );
          emit(SearchForCourseState.success(syncedData));
        },
        failure: (message) {
          emit(SearchForCourseState.failure(message));
        },
      );
    } else {
      emit(SearchForCourseState.initial());
    }
  }

  void updateCart(CourseResponseDataCourseModel courseData) {
    CartCoursesModel cartCourse = CartCoursesModel(
      id: courseData.id,
      code: courseData.code,
      price: courseData.price,
      name: UserProfileResponseDataLocalizedNameModel(ar: courseData.name.ar, en: courseData.name.en),
      instructorName: UserProfileResponseDataLocalizedNameModel(ar: courseData.instructor.username.ar, en: courseData.instructor.username.en),
    );
    state.whenOrNull(
      success: (data) {
        bool isInCart = HiveHelper.cart.courses.where((course) => course.id == courseData.id && course.code == courseData.code).toList().isNotEmpty;
        List<CourseResponseDataCourseModel> updatedCourses = data.data.map((course) {
          if (course.id == courseData.id && course.code == courseData.code) {
            return course.copyWith(addedToCart: !isInCart);
          }
          return course;
        }).toList();
        if (isInCart) {
          HiveHelper.removeFromCart(courseData.id);
        } else {
          HiveHelper.saveToCart(cartCourse);
        }
        emit(SearchForCourseState.success(data.copyWith(data: updatedCourses)));
      },
    );
  }
}
