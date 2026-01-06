class VideoMaterialResponseDataModel {
  final int count;
  final List<String> urls;

  VideoMaterialResponseDataModel({required this.urls, required this.count});

  factory VideoMaterialResponseDataModel.fromJson(Map<String, dynamic> json) {
    return VideoMaterialResponseDataModel(count: json["count"], urls: List<String>.from(json["urls"].map((url) => url.startsWith("https://") ? url : "https://$url")));
  }
}
