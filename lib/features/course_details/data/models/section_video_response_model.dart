class SectionVideoResponseModel {
  final String url;
  String? duration, thumbnail;

  SectionVideoResponseModel({required this.url, this.duration, this.thumbnail});

  factory SectionVideoResponseModel.fromJson(Map<String, dynamic> json) {
    return SectionVideoResponseModel(url: (json["url"] as String).startsWith("https://") ? json["url"] : "https://${json["url"]}");
  }
}
