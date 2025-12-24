class CourseModel {
  final bool success;
  final String message;
  final CoursesData data;
  final DateTime timestamp;

  CourseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.timestamp,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) => CourseModel(
        success: json['success'],
        message: json['message'],
        data: CoursesData.fromJson(json['data']),
        timestamp: DateTime.parse(json['timestamp']),
      );
}

class CoursesData {
  final int fullCoursesCount;
  final int sectionAccessCount;
  final List<Course> fullCourses;
  final List<dynamic> sectionAccess;

  CoursesData({
    required this.fullCoursesCount,
    required this.sectionAccessCount,
    required this.fullCourses,
    required this.sectionAccess,
  });

  factory CoursesData.fromJson(Map<String, dynamic> json) => CoursesData(
        fullCoursesCount: json['fullCoursesCount'],
        sectionAccessCount: json['sectionAccessCount'],
        fullCourses: List<Course>.from(json['fullCourses'].map((x) => Course.fromJson(x))),
        sectionAccess: List<dynamic>.from(json['sectionAccess']),
      );
}

class Course {
  final Map<String, String> name;
  final Map<String, String> description;
  final String id;
  final int price;
  final Instructor instructor;
  final String freeVideo;
  final List<Section> sections;
  final List<String> students;
  final DateTime startAt;
  final DateTime endAt;
  final bool isActive;
  final String createdBy;
  final List<dynamic> ratings;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String code;
  final int ratingCount;
  final double ratingAverage;
  final int finalPrice;
  final int courseStudentCount;
  final int sectionStudentCount;

  Course({
    required this.name,
    required this.description,
    required this.id,
    required this.price,
    required this.instructor,
    required this.freeVideo,
    required this.sections,
    required this.students,
    required this.startAt,
    required this.endAt,
    required this.isActive,
    required this.createdBy,
    required this.ratings,
    required this.createdAt,
    required this.updatedAt,
    required this.code,
    required this.ratingCount,
    required this.ratingAverage,
    required this.finalPrice,
    required this.courseStudentCount,
    required this.sectionStudentCount,
  });

  factory Course.fromJson(Map<String, dynamic> json) => Course(
        name: Map<String, String>.from(json['name']),
        description: Map<String, String>.from(json['description']),
        id: json['_id'],
        price: json['price'],
        instructor: Instructor.fromJson(json['instructor']),
        freeVideo: json['freeVideo'],
        sections: List<Section>.from(json['sections'].map((x) => Section.fromJson(x))),
        students: List<String>.from(json['students']),
        startAt: DateTime.parse(json['startAt']),
        endAt: DateTime.parse(json['endAt']),
        isActive: json['isActive'],
        createdBy: json['createdBy'],
        ratings: List<dynamic>.from(json['ratings']),
        createdAt: DateTime.parse(json['createdAt']),
        updatedAt: DateTime.parse(json['updatedAt']),
        code: json['code'],
        ratingCount: json['ratingCount'],
        ratingAverage: (json['ratingAverage'] as num).toDouble(),
        finalPrice: json['finalPrice'],
        courseStudentCount: json['courseStudentCount'],
        sectionStudentCount: json['sectionStudentCount'],
      );
}

class Instructor {
  final Map<String, String> firstname;
  final Map<String, String> lastname;
  final String id;
  final String code;
  final Map<String, String> username;

  Instructor({
    required this.firstname,
    required this.lastname,
    required this.id,
    required this.code,
    required this.username,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) => Instructor(
        firstname: Map<String, String>.from(json['firstname']),
        lastname: Map<String, String>.from(json['lastname']),
        id: json['_id'],
        code: json['code'],
        username: Map<String, String>.from(json['username']),
      );
}

class Section {
  final Map<String, String> name;
  final List<Video> videos;
  final int price;
  final List<dynamic> students;
  final String id;
  final List<dynamic> questions;

  Section({
    required this.name,
    required this.videos,
    required this.price,
    required this.students,
    required this.id,
    required this.questions,
  });

  factory Section.fromJson(Map<String, dynamic> json) => Section(
        name: Map<String, String>.from(json['name']),
        videos: List<Video>.from(json['videos'].map((x) => Video.fromJson(x))),
        price: json['price'],
        students: List<dynamic>.from(json['students']),
        id: json['_id'],
        questions: List<dynamic>.from(json['questions']),
      );
}

class Video {
  final Map<String, String> name;
  final String video;
  final List<dynamic> materials;
  final bool isWatched;
  final String id;

  Video({
    required this.name,
    required this.video,
    required this.materials,
    required this.isWatched,
    required this.id,
  });

  factory Video.fromJson(Map<String, dynamic> json) => Video(
        name: Map<String, String>.from(json['name']),
        video: json['video'],
        materials: List<dynamic>.from(json['materials']),
        isWatched: json['isWatched'],
        id: json['_id'],
      );
}