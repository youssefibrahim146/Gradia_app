import 'package:gradia/features/course/data/model/course_response_data_course_instructor_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_localized_name_model.dart';

class CourseResponseDataSectionModel {
  final String id, code;
  final int price, ratingAverage;
  final CourseResponseDataLocalizedNameModel name;
  final CourseResponseDataLocalizedNameModel description;
  final CourseResponseDataCourseInstructorModel instructor;
  final List<CourseResponseDataCourseSectionModel> sections;

  CourseResponseDataSectionModel({
    required this.id,
    required this.code,
    required this.name,
    required this.price,
    required this.sections,
    required this.instructor,
    required this.description,
    required this.ratingAverage,
  });

  factory CourseResponseDataSectionModel.fromJson(Map<String, dynamic> json) {
    return CourseResponseDataSectionModel(
      id: json["_id"],
      code: json["code"],
      price: json["price"],
      ratingAverage: json["ratingAverage"],
      name: CourseResponseDataLocalizedNameModel.fromJson(json["name"]),
      description: CourseResponseDataLocalizedNameModel.fromJson(json["description"]),
      instructor: CourseResponseDataCourseInstructorModel.fromJson(json["instructor"]),
      sections: List<CourseResponseDataCourseSectionModel>.from(json["sections"].map((section) => CourseResponseDataCourseSectionModel.fromJson(section))),
    );
  }
}
