class ExploreCourseFreeVideoModel {
  final String url;
  String? duration, thumbnail;

  ExploreCourseFreeVideoModel({required this.url, this.duration, this.thumbnail});

  factory ExploreCourseFreeVideoModel.fromJson(Map<String, dynamic> json) {
    return ExploreCourseFreeVideoModel(url: (json["url"] as String).startsWith("https://") ? json["url"] : "https://${json["url"]}");
  }
}
