import 'package:hive/hive.dart';

part 'user_profile_response_data_localized_name_model.g.dart';

@HiveType(typeId: 2)
class UserProfileResponseDataLocalizedNameModel {
  @HiveField(0)
  final String ar;
  @HiveField(1)
  final String en;

  UserProfileResponseDataLocalizedNameModel({required this.ar, required this.en});

  UserProfileResponseDataLocalizedNameModel copyWith({String? en, String? ar}) {
    return UserProfileResponseDataLocalizedNameModel(en: en ?? this.en, ar: ar ?? this.ar);
  }

  factory UserProfileResponseDataLocalizedNameModel.fromJson(Map<String, dynamic> json) {
    return UserProfileResponseDataLocalizedNameModel(ar: json["ar"] ?? "", en: json["en"] ?? "");
  }
}
