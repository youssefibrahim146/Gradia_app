import 'package:gradia/features/course/data/model/course_response_data_course_instructor_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_localized_name_model.dart';

class CourseResponseDataCourseModel {
  final String id;
  final int price;
  bool addedToCart;
  final String code;
  bool isAllSelected;
  final bool isActive;
  final int finalPrice;
  final int ratingCount;
  final String freeVideo;
  final String createdBy;
  final double ratingAverage;
  final List<String> students;
  final int courseStudentCount;
  final int sectionStudentCount;
  final CourseResponseDataLocalizedNameModel name;
  final CourseResponseDataLocalizedNameModel description;
  final CourseResponseDataCourseInstructorModel instructor;
  final List<CourseResponseDataCourseSectionModel> sections;

  CourseResponseDataCourseModel({
    required this.id,
    required this.code,
    required this.name,
    required this.price,
    required this.isActive,
    required this.sections,
    required this.students,
    required this.createdBy,
    required this.freeVideo,
    required this.finalPrice,
    required this.instructor,
    this.addedToCart = false,
    required this.description,
    required this.ratingCount,
    this.isAllSelected = false,
    required this.ratingAverage,
    required this.courseStudentCount,
    required this.sectionStudentCount,
  });

  CourseResponseDataCourseModel copyWith({bool? addedToCart, List<CourseResponseDataCourseSectionModel>? sections, bool? isAllSelected}) {
    return CourseResponseDataCourseModel(
      id: id,
      code: code,
      name: name,
      price: price,
      isActive: isActive,
      students: students,
      createdBy: createdBy,
      freeVideo: freeVideo,
      finalPrice: finalPrice,
      instructor: instructor,
      description: description,
      ratingCount: ratingCount,
      ratingAverage: ratingAverage,
      sections: sections ?? this.sections,
      courseStudentCount: courseStudentCount,
      sectionStudentCount: sectionStudentCount,
      addedToCart: addedToCart ?? this.addedToCart,
      isAllSelected: isAllSelected ?? this.isAllSelected,
    );
  }

  factory CourseResponseDataCourseModel.fromJson(Map<String, dynamic> json) {
    return CourseResponseDataCourseModel(
      id: json["_id"],
      code: json["code"],
      price: json["price"],
      isActive: json["isActive"],
      createdBy: json["createdBy"],
      freeVideo: json["freeVideo"],
      finalPrice: json["finalPrice"],
      ratingCount: json["ratingCount"],
      students: List<String>.from(json["students"]),
      courseStudentCount: json["courseStudentCount"],
      sectionStudentCount: json["sectionStudentCount"],
      ratingAverage: (json["ratingAverage"] as num).toDouble(),
      name: CourseResponseDataLocalizedNameModel.fromJson(json["name"]),
      description: CourseResponseDataLocalizedNameModel.fromJson(json["description"]),
      instructor: CourseResponseDataCourseInstructorModel.fromJson(json["instructor"]),
      sections: List<CourseResponseDataCourseSectionModel>.from(json["sections"].map((section) => CourseResponseDataCourseSectionModel.fromJson(section))),
    );
  }
}
