class CourseRecordedVideoModel {
  final String url;
  String? duration, thumbnail;

  CourseRecordedVideoModel({required this.url, this.duration, this.thumbnail});

  factory CourseRecordedVideoModel.fromJson(Map<String, dynamic> json) {
    return CourseRecordedVideoModel(url: (json["url"] as String).startsWith("https://") ? json["url"] : "https://${json["url"]}");
  }
}
