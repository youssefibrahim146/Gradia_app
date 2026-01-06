import "package:gradia/features/course/data/model/course_response_data_course_model.dart";

class ExploreCoursesResponseModel {
  final bool success;
  final String message;
  final String timestamp;
  final List<CourseResponseDataCourseModel> data;

  ExploreCoursesResponseModel({required this.data, required this.success, required this.message, required this.timestamp});

  ExploreCoursesResponseModel copyWith({List<CourseResponseDataCourseModel>? data}) {
    return ExploreCoursesResponseModel(message: message, success: success, timestamp: timestamp, data: data ?? this.data);
  }

  factory ExploreCoursesResponseModel.fromJson(Map<String, dynamic> json) {
    return ExploreCoursesResponseModel(
      success: json["success"],
      message: json["message"],
      timestamp: json["timestamp"],
      data: List<CourseResponseDataCourseModel>.from(json["data"].map((course) => CourseResponseDataCourseModel.fromJson(course))),
    );
  }
}
