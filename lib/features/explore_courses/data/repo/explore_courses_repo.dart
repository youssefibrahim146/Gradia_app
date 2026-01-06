import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/explore_courses/data/model/explore_courses_model.dart';

class ExploreCoursesRepo {
  final ApiConsumer api;

  ExploreCoursesRepo(this.api);

  Future<ApiResult<ExploreCoursesResponseModel>> searchForCourse(String value) async {
    try {
      final response = await api.get(EndPoint.search + value);

      ExploreCoursesResponseModel exploreCoursesResponse = ExploreCoursesResponseModel.fromJson(response);
      return ApiResult.success(exploreCoursesResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e, s) {
      print(s);
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
