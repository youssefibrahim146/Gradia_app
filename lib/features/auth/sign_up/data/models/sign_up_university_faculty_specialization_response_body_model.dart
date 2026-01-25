import 'package:gradia/core/shared/models/localized_text_model.dart';

class SignUpUniversityFacultySpecializationResponseBodyModel {
  String id;
  LocalizedTextModel name;

  SignUpUniversityFacultySpecializationResponseBodyModel({required this.id, required this.name});

  factory SignUpUniversityFacultySpecializationResponseBodyModel.fromJson(Map<String, dynamic> json) {
    return SignUpUniversityFacultySpecializationResponseBodyModel(id: json["_id"], name: LocalizedTextModel.fromJson(json["name"]));
  }
}
