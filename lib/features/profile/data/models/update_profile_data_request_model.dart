import 'dart:convert';

import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/shared/models/localized_text_model.dart';

class UpdateProfileDataRequestModel {
  final String? faculty;
  final String? university;
  final LocalizedTextModel? lastname;
  final LocalizedTextModel? firstname;
  final List<String>? specializations;

  UpdateProfileDataRequestModel({this.faculty, this.lastname, this.firstname, this.university, this.specializations});

  Map<String, dynamic> toFormData() {
    final Map<String, dynamic> data = {"phone": HiveHelper.user!.phone};
    if (faculty != null && (faculty ?? "").isNotEmpty) {
      data["faculty"] = faculty;
    }
    if (university != null && (university ?? "").isNotEmpty) {
      data["university"] = university;
    }
    if (lastname != null) {
      data["lastname"] = jsonEncode(lastname!.toJson());
    }
    if (firstname != null) {
      data["firstname"] = jsonEncode(firstname!.toJson());
    }
    if (specializations != null && (specializations ?? []).isNotEmpty) {
      data["specializations"] = jsonEncode(specializations!);
    }
    return data;
  }
}
