import 'package:gradia/features/splash/data/models/user_profile_response_data_localized_name_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_profile_pic_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_university_faculty_specializations_model.dart';
import 'package:hive/hive.dart';

part 'user_profile_response_data_model.g.dart';

@HiveType(typeId: 1)
class UserProfileResponseDataModel {
  @HiveField(0)
  String id;
  @HiveField(1)
  String code;
  @HiveField(2)
  String role;
  @HiveField(3)
  String phone;
  @HiveField(4)
  String email;
  @HiveField(5)
  String gender;
  @HiveField(6)
  UserProfileResponseDataProfilePicModel profilePic;
  @HiveField(7)
  UserProfileResponseDataLocalizedNameModel username;
  @HiveField(8)
  UserProfileResponseDataLocalizedNameModel lastname;
  @HiveField(9)
  UserProfileResponseDataLocalizedNameModel firstname;
  @HiveField(10)
  UserProfileUniversityFacultySpecializationsModel faculty;
  @HiveField(11)
  UserProfileUniversityFacultySpecializationsModel university;
  @HiveField(12)
  List<UserProfileUniversityFacultySpecializationsModel> specializations;

  UserProfileResponseDataModel({
    required this.id,
    required this.code,
    required this.role,
    required this.phone,
    required this.email,
    required this.gender,
    required this.faculty,
    required this.username,
    required this.lastname,
    required this.firstname,
    required this.profilePic,
    required this.university,
    required this.specializations,
  });

  UserProfileResponseDataModel copyWith({
    UserProfileResponseDataProfilePicModel? profilePic,
    UserProfileResponseDataLocalizedNameModel? username,
    UserProfileResponseDataLocalizedNameModel? lastname,
    UserProfileResponseDataLocalizedNameModel? firstname,
    UserProfileUniversityFacultySpecializationsModel? faculty,
    UserProfileUniversityFacultySpecializationsModel? university,
    List<UserProfileUniversityFacultySpecializationsModel>? specializations,
  }) {
    return UserProfileResponseDataModel(
      id: id,
      code: code,
      role: role,
      phone: phone,
      email: email,
      gender: gender,
      faculty: faculty ?? this.faculty,
      username: username ?? this.username,
      lastname: lastname ?? this.lastname,
      firstname: firstname ?? this.firstname,
      profilePic: profilePic ?? this.profilePic,
      university: university ?? this.university,
      specializations: specializations ?? this.specializations,
    );
  }

  factory UserProfileResponseDataModel.fromJson(Map<String, dynamic> json) {
    return UserProfileResponseDataModel(
      id: json["id"],
      code: json["code"],
      role: json["role"],
      phone: json["phone"],
      email: json["email"],
      gender: json["gender"],
      username: UserProfileResponseDataLocalizedNameModel.fromJson(json["username"]),
      lastname: UserProfileResponseDataLocalizedNameModel.fromJson(json["lastname"]),
      firstname: UserProfileResponseDataLocalizedNameModel.fromJson(json["firstname"]),
      faculty: UserProfileUniversityFacultySpecializationsModel.fromJson(json["faculty"]),
      university: UserProfileUniversityFacultySpecializationsModel.fromJson(json["university"]),
      profilePic: UserProfileResponseDataProfilePicModel.fromJson(json["profilePic"] ?? {"key": "", "url": ""}),
      specializations: List<UserProfileUniversityFacultySpecializationsModel>.from(
        json["Specializations"].map((specialization) => UserProfileUniversityFacultySpecializationsModel.fromJson(specialization)),
      ),
    );
  }
}
