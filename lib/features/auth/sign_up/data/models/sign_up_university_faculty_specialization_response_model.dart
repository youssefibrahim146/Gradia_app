import 'package:gradia/features/auth/sign_up/data/models/sign_up_university_faculty_specialization_response_body_model.dart';

class SignUpUniversityFacultySpecializationResponseModel {
  bool success;
  String message;
  List<SignUpUniversityFacultySpecializationResponseBodyModel> data;

  SignUpUniversityFacultySpecializationResponseModel({required this.data, required this.success, required this.message});

  factory SignUpUniversityFacultySpecializationResponseModel.fromJson(Map<String, dynamic> json) {
    return SignUpUniversityFacultySpecializationResponseModel(
      success: json["success"],
      message: json["message"],
      data: List<SignUpUniversityFacultySpecializationResponseBodyModel>.from(json["data"].map((data) => SignUpUniversityFacultySpecializationResponseBodyModel.fromJson(data))),
    );
  }
}
