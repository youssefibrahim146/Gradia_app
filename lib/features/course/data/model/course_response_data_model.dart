import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_section_model.dart';

class CourseResponseDataModel {
  final List<CourseResponseDataCourseModel> fullCourses;
  final List<CourseResponseDataSectionModel> sectionAccess;

  CourseResponseDataModel({required this.fullCourses, required this.sectionAccess});

  factory CourseResponseDataModel.fromJson(Map<String, dynamic> json) {
    return CourseResponseDataModel(
      fullCourses: List<CourseResponseDataCourseModel>.from(json["fullCourses"].map((course) => CourseResponseDataCourseModel.fromJson(course))),
      sectionAccess: List<CourseResponseDataSectionModel>.from(json["sectionAccess"].map((section) => CourseResponseDataSectionModel.fromJson(section["course"]))),
    );
  }
}
