import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/core/utils/extensions/duration_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course_details/data/models/section_video_response_model.dart';
import 'package:gradia/features/course_details/data/models/video_material_response_model.dart';
import 'package:video_player/video_player.dart';

class CourseMaterialsRepo {
  final ApiConsumer api;

  CourseMaterialsRepo(this.api);

  Future<ApiResult<List<List<SectionVideoResponseModel>>>> getSectionVideos(CourseResponseDataCourseModel course) async {
    try {
      List<List<SectionVideoResponseModel>> returnedVideos = [];
      for (var section in course.sections) {
        List<SectionVideoResponseModel> sectionVideos = [];
        for (var video in section.videos) {
          final response = await api.get("${EndPoint.course}/${course.id}/video/${section.id}/${video.id}");
          SectionVideoResponseModel videoParsed = SectionVideoResponseModel.fromJson(response);
          VideoPlayerController controller = VideoPlayerController.networkUrl(Uri.parse(videoParsed.url));
          await controller.initialize();
          videoParsed.duration = controller.value.duration.formatDuration;
          videoParsed.thumbnail = await videoParsed.url.generateThumbnail;
          sectionVideos.add(videoParsed);
        }
        returnedVideos.add(sectionVideos);
      }

      return ApiResult.success(returnedVideos);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }

  Future<ApiResult<List<List<VideoMaterialResponseModel>>>> getVideosMaterials(CourseResponseDataCourseModel course) async {
    try {
      List<List<VideoMaterialResponseModel>> returnedMaterials = [];
      for (var section in course.sections) {
        List<VideoMaterialResponseModel> videoMaterials = [];
        for (var video in section.videos) {
          final response = await api.get("${EndPoint.course}/${course.id}/video/${section.id}/${video.id}/material");
          VideoMaterialResponseModel materialParsed = VideoMaterialResponseModel.fromJson(response);
          videoMaterials.add(materialParsed);
        }
        returnedMaterials.add(videoMaterials);
      }

      return ApiResult.success(returnedMaterials);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
