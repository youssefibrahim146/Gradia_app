import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/core/utils/extensions/duration_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/explore_courses_details/data/models/explore_course_free_video_model.dart';
import 'package:video_player/video_player.dart';

class ExploreCoursesDetailsRepo {
  final ApiConsumer api;

  ExploreCoursesDetailsRepo(this.api);

  Future<ApiResult<ExploreCourseFreeVideoModel>> getFreeVideos(String courseId) async {
    try {
      final response = await api.get("${EndPoint.course}/$courseId/free-video");

      ExploreCourseFreeVideoModel videoParsed = ExploreCourseFreeVideoModel.fromJson(response);
      VideoPlayerController controller = VideoPlayerController.networkUrl(Uri.parse(videoParsed.url));
      await controller.initialize();
      videoParsed.duration = controller.value.duration.formatDuration;
      videoParsed.thumbnail = await videoParsed.url.generateThumbnail;
      return ApiResult.success(videoParsed);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }

  Future<ApiResult<bool>> joinCourse(String courseId) async {
    try {
      final response = await api.put("${EndPoint.course}/$courseId/join");
      if (response["success"]) {
        return ApiResult.success(true);
      } else {
        return ApiResult.failure(response["message"]);
      }
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
