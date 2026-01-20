import "package:gradia/features/course/data/model/course_response_data_course_model.dart";

class WishListCoursesResponseModel {
  final bool success;
  final String message;
  final CourseResponseDataCourseModel data;

  WishListCoursesResponseModel({required this.data, required this.success, required this.message});

  WishListCoursesResponseModel copyWith({CourseResponseDataCourseModel? data}) {
    return WishListCoursesResponseModel(message: message, success: success, data: data ?? this.data);
  }

  factory WishListCoursesResponseModel.fromJson(Map<String, dynamic> json) {
    return WishListCoursesResponseModel(success: json["success"], message: json["message"], data: CourseResponseDataCourseModel.fromJson(json["data"]));
  }
}
