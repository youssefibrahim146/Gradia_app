import 'package:gradia/features/course/data/model/course_response_data_model.dart';

class CourseResponseModel {
  final bool success;
  final String message;
  final DateTime timestamp;
  final CourseResponseDataModel data;

  CourseResponseModel({required this.success, required this.message, required this.timestamp, required this.data});

  factory CourseResponseModel.fromJson(Map<String, dynamic> json) {
    return CourseResponseModel(success: json["success"], message: json["message"], data: CourseResponseDataModel.fromJson(json["data"]), timestamp: DateTime.parse(json["timestamp"]));
  }
}
