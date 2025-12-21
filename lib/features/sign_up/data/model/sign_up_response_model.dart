import 'package:gradia/core/widgets/localized_text.dart';

class SignUpResponseModel {
  final bool success;
  final String message;
  final UserData data;
  final String timestamp;

  SignUpResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.timestamp,
  });

  factory SignUpResponseModel.fromJson(Map<String, dynamic> json) {
    return SignUpResponseModel(
      success: json['success'],
      message: json['message'],
      data: UserData.fromJson(json['data']),
      timestamp: json['timestamp'],
    );
  }
}

class UserData {
  final LocalizedText firstname;
  final LocalizedText lastname;
  final LocalizedText username;
  final String phone;
  final String email;
  final String password;
  final String gender;
  final String role;
  final String university;
  final String faculty;
  final List<String> specializations;
  final String profilePic;
  final bool isActive;
  final bool isConfirmed;
  final String id;
  final String createdAt;
  final String updatedAt;
  final String code;
  final int version;

  UserData({
    required this.firstname,
    required this.lastname,
    required this.username,
    required this.phone,
    required this.email,
    required this.password,
    required this.gender,
    required this.role,
    required this.university,
    required this.faculty,
    required this.specializations,
    required this.profilePic,
    required this.isActive,
    required this.isConfirmed,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.code,
    required this.version,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      firstname: LocalizedText.fromJson(json['firstname']),
      lastname: LocalizedText.fromJson(json['lastname']),
      username: LocalizedText.fromJson(json['username']),
      phone: json['phone'],
      email: json['email'],
      password: json['password'],
      gender: json['gender'],
      role: json['role'],
      university: json['university'],
      faculty: json['faculty'],
      specializations: List<String>.from(json['Specializations']),
      profilePic: json['profilePic'],
      isActive: json['isActive'],
      isConfirmed: json['isConfirmed'],
      id: json['_id'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      code: json['code'],
      version: json['__v'],
    );
  }
}
