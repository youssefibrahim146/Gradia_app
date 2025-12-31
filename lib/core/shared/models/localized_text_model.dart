class LocalizedTextModel {
  final String? ar;
  final String? en;

  const LocalizedTextModel({required this.ar, required this.en});

  factory LocalizedTextModel.fromJson(Map<String, dynamic> json) {
    return LocalizedTextModel(ar: json["ar"], en: json["en"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if ((ar != null && (ar ?? "").isNotEmpty) || en != null && (en ?? "").isNotEmpty) {
      data["ar"] = ar;
      data["en"] = en;
    }
    return data;
  }
}
