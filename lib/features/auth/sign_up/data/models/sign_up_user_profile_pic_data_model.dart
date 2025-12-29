class SignUpUserProfilePicDataModel {
  String key, url;

  SignUpUserProfilePicDataModel({required this.key, required this.url});

  factory SignUpUserProfilePicDataModel.fromJson(Map<String, dynamic> json) {
    return SignUpUserProfilePicDataModel(key: json["key"], url: (json["url"] as String).startsWith("https://") ? json["url"] : "https://${json["url"]}");
  }
}
