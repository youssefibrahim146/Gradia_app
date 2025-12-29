class BannerResponseDataImageModel {
  String key, url;

  BannerResponseDataImageModel({required this.key, required this.url});

  factory BannerResponseDataImageModel.fromJson(Map<String, dynamic> json) {
    return BannerResponseDataImageModel(key: json["key"], url: (json["url"] as String).startsWith("https://") ? json["url"] : "https://${json["url"]}");
  }
}
