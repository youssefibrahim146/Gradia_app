import 'package:gradia/core/shared/models/localized_text_model.dart';

class CertificatiesModel {
  final bool success;
  final String message;
  final List<CertificateModel> data;
  final String timestamp;

  CertificatiesModel({
    required this.success,
    required this.message,
    required this.data,
    required this.timestamp,
  });

  factory CertificatiesModel.fromJson(Map<String, dynamic> json) {
    return CertificatiesModel(
      success: json['success'],
      message: json['message'],
      data: List<CertificateModel>.from(
        json['data'].map((e) => CertificateModel.fromJson(e)),
      ),
      timestamp: json['timestamp'],
    );
  }
}

class CertificateModel {
  final LocalizedTextModel courseName;
  final LocalizedTextModel courseDescription;
  final String id;
  final String certificate;
  final InstructorModel instructor;
  final String courseId;
  final List<dynamic> students;
  final String createdAt;
  final String updatedAt;

  CertificateModel({
    required this.courseName,
    required this.courseDescription,
    required this.id,
    required this.certificate,
    required this.instructor,
    required this.courseId,
    required this.students,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CertificateModel.fromJson(Map<String, dynamic> json) {
    return CertificateModel(
      courseName: LocalizedTextModel.fromJson(json['courseName']),
      courseDescription: LocalizedTextModel.fromJson(json['courseDescription']),
      id: json['_id'],
      certificate: json['certificate'],
      instructor: InstructorModel.fromJson(json['instructorId']),
      courseId: json['courseId'],
      students: json['students'] ?? [],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}

class InstructorModel {
  final String id;
  final String email;
  final String code;
  final LocalizedTextModel username;

  InstructorModel({
    required this.id,
    required this.email,
    required this.code,
    required this.username,
  });

  factory InstructorModel.fromJson(Map<String, dynamic> json) {
    return InstructorModel(
      id: json['_id'],
      email: json['email'],
      code: json['code'],
      username: LocalizedTextModel.fromJson(json['username']),
    );
  }
}
