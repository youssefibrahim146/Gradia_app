import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/core/utils/extensions/duration_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/course_recorded_video/data/models/course_recorded_video_model.dart';
import 'package:video_player/video_player.dart';

class CourseRecodedVideoRepo {
  final ApiConsumer api;

  CourseRecodedVideoRepo(this.api);

  Future<ApiResult<CourseRecordedVideoModel>> getVideos(String courseId, String sectionId, String videoId) async {
    try {
      final response = await api.get("${EndPoint.course}/$courseId/video/$sectionId/$videoId");

      CourseRecordedVideoModel videoParsed = CourseRecordedVideoModel.fromJson(response);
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
}
