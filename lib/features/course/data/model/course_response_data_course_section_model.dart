import 'package:gradia/features/course/data/model/course_response_data_course_section_video_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_localized_name_model.dart';

class CourseResponseDataCourseSectionModel {
  final String id;
  final int price;
  bool isSelected;
  final CourseResponseDataLocalizedNameModel name;
  final List<CourseResponseDataCourseSectionVideoModel> videos;

  CourseResponseDataCourseSectionModel({required this.id, required this.price, required this.name, required this.videos, this.isSelected = false});

  CourseResponseDataCourseSectionModel copyWith({bool? isSelected}) {
    return CourseResponseDataCourseSectionModel(id: id, price: price, name: name, videos: videos, isSelected: isSelected ?? this.isSelected);
  }

  factory CourseResponseDataCourseSectionModel.fromJson(Map<String, dynamic> json) {
    return CourseResponseDataCourseSectionModel(
      id: json["_id"],
      price: json["price"],
      name: CourseResponseDataLocalizedNameModel.fromJson(json["name"]),
      videos: json["videos"] == null
          ? <CourseResponseDataCourseSectionVideoModel>[]
          : List<CourseResponseDataCourseSectionVideoModel>.from(json["videos"].map((video) => CourseResponseDataCourseSectionVideoModel.fromJson(video))),
    );
  }
}
