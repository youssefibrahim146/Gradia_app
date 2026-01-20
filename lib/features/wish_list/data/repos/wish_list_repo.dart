import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/wish_list/data/models/wish_list_courses_model.dart';

class WishListRepo {
  final ApiConsumer api;

  WishListRepo(this.api);

  Future<ApiResult<List<CourseResponseDataCourseModel>>> getWishListCourses() async {
    try {
      List<String> ids = HiveHelper.cart.courses.map((e) => e.id).toList();
      List<CourseResponseDataCourseModel> courses = [];
      for (String id in ids) {
        try {
          final response = await api.get("${EndPoint.course}/$id");
          WishListCoursesResponseModel courseResponse = WishListCoursesResponseModel.fromJson(response);
          courses.add(courseResponse.data);
        } catch (e) {
          continue;
        }
      }

      return ApiResult.success(courses);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
