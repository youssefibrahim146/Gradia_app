import 'dart:convert';
import 'dart:io';

import 'package:gradia/core/widgets/localized_text.dart';

class SignUpRequestModel {
  final LocalizedText? firstname;
  final LocalizedText? lastname;
  final String? email;
  final String? password;
  final String? phone;
  final String? gender;
  final String? university;
  final String? faculty;
  final List<String>? specializations;
  final File? civilIdPic;

  SignUpRequestModel({
    this.firstname,
    this.lastname,
    this.email,
    this.password,
    this.phone,
    this.gender,
    this.university,
    this.faculty,
    this.specializations,
    this.civilIdPic,
  });

  Map<String, dynamic> toJson() => {};
  Map<String, dynamic> toFormData() {
    final Map<String, dynamic> data = {
      'firstname': jsonEncode(firstname!.toJson()),
      'lastname': jsonEncode(lastname!.toJson()),

      'email': email,
      'password': password,
      'phone': phone,
      'gender': gender,
      'university': university,
      'faculty': faculty,

      'Specializations': jsonEncode(specializations),
    };

    if (civilIdPic != null) {
      data['civilIdPic'] = civilIdPic!.path;
    }

    return data;
  }
}
