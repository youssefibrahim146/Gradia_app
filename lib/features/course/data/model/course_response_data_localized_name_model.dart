class CourseResponseDataLocalizedNameModel {
  final String ar;
  final String en;

  CourseResponseDataLocalizedNameModel({required this.ar, required this.en});

  factory CourseResponseDataLocalizedNameModel.fromJson(Map<String, dynamic> json) {
    return CourseResponseDataLocalizedNameModel(ar: json["ar"] ?? "", en: json["en"] ?? "");
  }
}
