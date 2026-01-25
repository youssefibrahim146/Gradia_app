import 'package:gradia/features/splash/data/models/user_profile_response_data_localized_name_model.dart';
import 'package:hive/hive.dart';

part 'user_profile_university_faculty_specializations_model.g.dart';

@HiveType(typeId: 7)
class UserProfileUniversityFacultySpecializationsModel {
  @HiveField(0)
  String id;
  @HiveField(1)
  UserProfileResponseDataLocalizedNameModel name;

  UserProfileUniversityFacultySpecializationsModel({required this.id, required this.name});

  UserProfileUniversityFacultySpecializationsModel copyWith({UserProfileResponseDataLocalizedNameModel? name}) {
    return UserProfileUniversityFacultySpecializationsModel(id: id, name: name ?? this.name);
  }

  factory UserProfileUniversityFacultySpecializationsModel.fromJson(Map<String, dynamic> json) {
    return UserProfileUniversityFacultySpecializationsModel(id: json["_id"], name: UserProfileResponseDataLocalizedNameModel.fromJson(json["name"]));
  }
}
