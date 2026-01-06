import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/course/data/model/course_response_data_model.dart';
import 'package:gradia/features/course/data/model/course_response_model.dart';

class CoursesRepo {
  final ApiConsumer api;

  CoursesRepo(this.api);

  Future<ApiResult<CourseResponseDataModel>> getCourse() async {
    try {
      final response = await api.get(EndPoint.payedCourses);

      CourseResponseModel getCoursesResponse = CourseResponseModel.fromJson(response);
      return ApiResult.success(getCoursesResponse.data);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
