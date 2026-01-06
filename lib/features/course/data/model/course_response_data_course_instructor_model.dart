import 'package:gradia/features/course/data/model/course_response_data_localized_name_model.dart';

class CourseResponseDataCourseInstructorModel {
  final String id;
  final String code;
  final CourseResponseDataLocalizedNameModel lastname;
  final CourseResponseDataLocalizedNameModel username;
  final CourseResponseDataLocalizedNameModel firstname;

  CourseResponseDataCourseInstructorModel({required this.id, required this.code, required this.username, required this.lastname, required this.firstname});

  factory CourseResponseDataCourseInstructorModel.fromJson(Map<String, dynamic> json) {
    return CourseResponseDataCourseInstructorModel(
      id: json["_id"],
      code: json["code"],
      lastname: CourseResponseDataLocalizedNameModel.fromJson(json["lastname"]),
      username: CourseResponseDataLocalizedNameModel.fromJson(json["username"]),
      firstname: CourseResponseDataLocalizedNameModel.fromJson(json["firstname"]),
    );
  }
}
