class LocalizedTextModel {
  final String? ar;
  final String? en;

  const LocalizedTextModel({required this.ar, required this.en});

  factory LocalizedTextModel.fromJson(Map<String, dynamic> json) {
    return LocalizedTextModel(ar: json["ar"], en: json["en"]);
  }

  Map<String, dynamic> toJson() {
    return {"ar": ar, "en": en};
  }
}
