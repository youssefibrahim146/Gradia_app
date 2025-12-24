import 'package:gradia/core/shared/models/localized_text_model.dart';

class ExploreCoursesModel {
  final bool success;
  final String message;
  final List<CourseModel> data;
  final String timestamp;

  ExploreCoursesModel({required this.success, required this.message, required this.data, required this.timestamp});

  factory ExploreCoursesModel.fromJson(Map<String, dynamic> json) {
    return ExploreCoursesModel(success: json['success'], message: json['message'], data: List<CourseModel>.from(json['data'].map((e) => CourseModel.fromJson(e))), timestamp: json['timestamp']);
  }
}

class CourseModel {
  final String id;
  final LocalizedTextModel name;
  final LocalizedTextModel description;
  final int price;
  final InstructorModel instructor;
  final String freeVideo;
  final List<SectionModel> sections;
  final DateTime startAt;
  final DateTime endAt;
  final bool isActive;
  final String code;
  final int ratingCount;
  final double ratingAverage;
  final int finalPrice;
  final int courseStudentCount;
  final int sectionStudentCount;

  CourseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.instructor,
    required this.freeVideo,
    required this.sections,
    required this.startAt,
    required this.endAt,
    required this.isActive,
    required this.code,
    required this.ratingCount,
    required this.ratingAverage,
    required this.finalPrice,
    required this.courseStudentCount,
    required this.sectionStudentCount,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['_id'],
      name: LocalizedTextModel.fromJson(json['name']),
      description: LocalizedTextModel.fromJson(json['description']),
      price: json['price'],
      instructor: InstructorModel.fromJson(json['instructor']),
      freeVideo: json['freeVideo'],
      sections: List<SectionModel>.from(json['sections'].map((e) => SectionModel.fromJson(e))),
      startAt: DateTime.parse(json['startAt']),
      endAt: DateTime.parse(json['endAt']),
      isActive: json['isActive'],
      code: json['code'],
      ratingCount: json['ratingCount'],
      ratingAverage: (json['ratingAverage'] as num).toDouble(),
      finalPrice: json['finalPrice'],
      courseStudentCount: json['courseStudentCount'],
      sectionStudentCount: json['sectionStudentCount'],
    );
  }
}

class InstructorModel {
  final String id;
  final LocalizedTextModel firstname;
  final LocalizedTextModel lastname;
  final LocalizedTextModel username;
  final String code;

  InstructorModel({required this.id, required this.firstname, required this.lastname, required this.username, required this.code});

  factory InstructorModel.fromJson(Map<String, dynamic> json) {
    return InstructorModel(
      id: json['_id'],
      firstname: LocalizedTextModel.fromJson(json['firstname']),
      lastname: LocalizedTextModel.fromJson(json['lastname']),
      username: LocalizedTextModel.fromJson(json['username']),
      code: json['code'],
    );
  }
}

class SectionModel {
  final String id;
  final LocalizedTextModel name;
  final int price;
  final List<VideoModel> videos;

  SectionModel({required this.id, required this.name, required this.price, required this.videos});

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(id: json['_id'], name: LocalizedTextModel.fromJson(json['name']), price: json['price'], videos: List<VideoModel>.from(json['videos'].map((e) => VideoModel.fromJson(e))));
  }
}

class VideoModel {
  final String id;
  final LocalizedTextModel name;
  final bool isWatched;

  VideoModel({required this.id, required this.name, required this.isWatched});

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(id: json['_id'], name: LocalizedTextModel.fromJson(json['name']), isWatched: json['isWatched']);
  }
}
