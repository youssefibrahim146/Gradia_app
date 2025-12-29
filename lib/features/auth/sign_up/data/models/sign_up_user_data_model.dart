import "package:gradia/core/shared/models/localized_text_model.dart";
import "package:gradia/features/auth/sign_up/data/models/sign_up_user_profile_pic_data_model.dart";

class SignUpUserDataModel {
  final String role;
  final String code;
  final String phone;
  final String email;
  final String gender;
  final bool isActive;
  final String faculty;
  final String password;
  final bool isConfirmed;
  final String createdAt;
  final String updatedAt;
  final String university;
  final LocalizedTextModel lastname;
  final LocalizedTextModel username;
  final LocalizedTextModel firstname;
  final List<String> specializations;
  final SignUpUserProfilePicDataModel profilePic;

  SignUpUserDataModel({
    required this.role,
    required this.code,
    required this.phone,
    required this.email,
    required this.gender,
    required this.faculty,
    required this.lastname,
    required this.username,
    required this.password,
    required this.isActive,
    required this.firstname,
    required this.createdAt,
    required this.updatedAt,
    required this.university,
    required this.profilePic,
    required this.isConfirmed,
    required this.specializations,
  });

  factory SignUpUserDataModel.fromJson(Map<String, dynamic> json) {
    return SignUpUserDataModel(
      code: json["code"],
      role: json["role"],
      phone: json["phone"],
      email: json["email"],
      gender: json["gender"],
      faculty: json["faculty"],
      isActive: json["isActive"],
      password: json["password"],
      createdAt: json["createdAt"],
      updatedAt: json["updatedAt"],
      university: json["university"],
      isConfirmed: json["isConfirmed"],
      lastname: LocalizedTextModel.fromJson(json["lastname"]),
      username: LocalizedTextModel.fromJson(json["username"]),
      firstname: LocalizedTextModel.fromJson(json["firstname"]),
      specializations: List<String>.from(json["Specializations"]),
      profilePic: SignUpUserProfilePicDataModel.fromJson(json["profilePic"] ?? {"key": "", "url": ""}),
    );
  }
}
