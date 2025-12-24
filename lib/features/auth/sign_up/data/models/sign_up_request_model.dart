import 'dart:convert';
import 'dart:io';

import 'package:gradia/core/shared/models/localized_text_model.dart';

class SignUpRequestModel {
  final String? phone;
  final String? email;
  final String? gender;
  final String? faculty;
  final String? password;
  final File? civilIdPic;
  final String? university;
  final LocalizedTextModel? lastname;
  final LocalizedTextModel? firstname;
  final List<String>? specializations;

  SignUpRequestModel({this.email, this.phone, this.gender, this.faculty, this.lastname, this.password, this.firstname, this.university, this.civilIdPic, this.specializations});

  Map<String, dynamic> toFormData() {
    print({
      "email": email,
      "phone": phone,
      "gender": gender,
      "faculty": faculty,
      "password": password,
      "university": university,
      "lastname": jsonEncode(lastname!.toJson()),
      "firstname": jsonEncode(firstname!.toJson()),
      "Specializations": jsonEncode(specializations),
    });
    final Map<String, dynamic> data = {
      "email": email,
      "phone": phone,
      "gender": gender,
      "faculty": faculty,
      "password": password,
      "university": university,
      "lastname": jsonEncode(lastname!.toJson()),
      "firstname": jsonEncode(firstname!.toJson()),
      "Specializations": jsonEncode(specializations),
    };
    if (civilIdPic != null) {
      data["civilIdPic"] = civilIdPic!.path;
    }
    return data;
  }
}
