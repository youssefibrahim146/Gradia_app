import 'package:gradia/features/splash/data/models/user_profile_response_data_localized_name_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_profile_pic_model.dart';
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
  String faculty;
  @HiveField(7)
  String university;
  @HiveField(8)
  List<String> specializations;
  @HiveField(9)
  UserProfileResponseDataProfilePicModel profilePic;
  @HiveField(10)
  UserProfileResponseDataLocalizedNameModel username;
  @HiveField(11)
  UserProfileResponseDataLocalizedNameModel lastname;
  @HiveField(12)
  UserProfileResponseDataLocalizedNameModel firstname;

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
    String? faculty,
    String? university,
    List<String>? specializations,
    UserProfileResponseDataProfilePicModel? profilePic,
    UserProfileResponseDataLocalizedNameModel? username,
    UserProfileResponseDataLocalizedNameModel? lastname,
    UserProfileResponseDataLocalizedNameModel? firstname,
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
      faculty: json["faculty"],
      university: json["university"],
      specializations: List<String>.from(json["Specializations"]),
      username: UserProfileResponseDataLocalizedNameModel.fromJson(json["username"]),
      lastname: UserProfileResponseDataLocalizedNameModel.fromJson(json["lastname"]),
      firstname: UserProfileResponseDataLocalizedNameModel.fromJson(json["firstname"]),
      profilePic: UserProfileResponseDataProfilePicModel.fromJson(json["profilePic"] ?? {"key": "", "url": ""}),
    );
  }
}
