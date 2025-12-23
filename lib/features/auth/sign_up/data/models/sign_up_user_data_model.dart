import "package:gradia/core/widgets/localized_text.dart";

class SignUpUserDataModel {
  final String id;
  final String role;
  final String code;
  final int version;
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
  final String profilePic;
  final LocalizedText lastname;
  final LocalizedText username;
  final LocalizedText firstname;
  final List<String> specializations;

  SignUpUserDataModel({
    required this.id,
    required this.role,
    required this.code,
    required this.phone,
    required this.email,
    required this.gender,
    required this.faculty,
    required this.version,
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
      id: json["_id"],
      code: json["code"],
      role: json["role"],
      phone: json["phone"],
      version: json["__v"],
      email: json["email"],
      gender: json["gender"],
      faculty: json["faculty"],
      isActive: json["isActive"],
      password: json["password"],
      createdAt: json["createdAt"],
      updatedAt: json["updatedAt"],
      university: json["university"],
      profilePic: json["profilePic"],
      isConfirmed: json["isConfirmed"],
      lastname: LocalizedText.fromJson(json["lastname"]),
      username: LocalizedText.fromJson(json["username"]),
      firstname: LocalizedText.fromJson(json["firstname"]),
      specializations: List<String>.from(json["Specializations"]),
    );
  }
}
