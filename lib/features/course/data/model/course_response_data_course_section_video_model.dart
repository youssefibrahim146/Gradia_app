import 'package:gradia/features/course/data/model/course_response_data_localized_name_model.dart';

class CourseResponseDataCourseSectionVideoModel {
  final String id;
  final String video;
  final bool isWatched;
  final CourseResponseDataLocalizedNameModel name;

  CourseResponseDataCourseSectionVideoModel({required this.id, required this.name, required this.video, required this.isWatched});

  factory CourseResponseDataCourseSectionVideoModel.fromJson(Map<String, dynamic> json) {
    return CourseResponseDataCourseSectionVideoModel(id: json["_id"], video: json["video"] ?? "", isWatched: json["isWatched"], name: CourseResponseDataLocalizedNameModel.fromJson(json["name"]));
  }
}
