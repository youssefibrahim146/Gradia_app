import 'package:gradia/features/course/data/model/course_response_data_course_section_video_model.dart';
import 'package:gradia/features/course_details/data/models/section_video_response_model.dart';
import 'package:gradia/features/course_details/data/models/video_material_response_model.dart';

class CourseRecordedArgsModel {
  final SectionVideoResponseModel videoData;
  final VideoMaterialResponseModel materialsData;
  final CourseResponseDataCourseSectionVideoModel video;

  CourseRecordedArgsModel({required this.video, required this.videoData, required this.materialsData});
}
