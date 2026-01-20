import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_video_model.dart';
import 'package:gradia/features/course_details/data/models/section_video_response_model.dart';
import 'package:gradia/features/course_details/data/models/video_material_response_model.dart';

class CourseRecordedArgsModel {
  final String videoId;
  final SectionVideoResponseModel videoData;
  final CourseResponseDataCourseModel course;
  final VideoMaterialResponseModel materialsData;
  final CourseResponseDataCourseSectionModel section;
  final CourseResponseDataCourseSectionVideoModel video;

  CourseRecordedArgsModel({required this.video, required this.videoId, required this.course, required this.section, required this.videoData, required this.materialsData});
}
