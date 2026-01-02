import 'package:hive/hive.dart';

part 'user_profile_response_data_profile_pic_model.g.dart';

@HiveType(typeId: 3)
class UserProfileResponseDataProfilePicModel {
  @HiveField(0)
  final String key;
  @HiveField(1)
  final String url;

  UserProfileResponseDataProfilePicModel({required this.key, required this.url});

  UserProfileResponseDataProfilePicModel copyWith({String? key, String? url}) {
    return UserProfileResponseDataProfilePicModel(key: key ?? this.key, url: url ?? this.url);
  }
  
  factory UserProfileResponseDataProfilePicModel.fromJson(Map<String, dynamic> json) {
    return UserProfileResponseDataProfilePicModel(key: json["kry"] ?? "", url: (json["url"] as String).startsWith("https://") ? json["url"] : "https://${json["url"]}");
  }
}
