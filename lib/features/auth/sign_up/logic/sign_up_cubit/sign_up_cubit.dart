import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/helpers/device_fingerprint_healper.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/shared/models/localized_text_model.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_request_model.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_response_model.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_university_faculty_specialization_response_body_model.dart';
import 'package:gradia/features/auth/sign_up/data/repos/sign_up_repo.dart';

part 'sign_up_cubit.freezed.dart';
part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRepo _repo;

  SignUpCubit(this._repo) : super(SignUpState.initial());

  File? civilIdPic;
  String email = "";
  String password = "";
  bool policies = false;
  String gender = "male";
  String repassword = "";
  String lastNameAr = "";
  String lastNameEn = "";
  String phoneNumber = "";
  String firstNameAr = "";
  String firstNameEn = "";
  String phoneNumberCode = "";
  bool stepOneIsTaped = false;
  bool stepTwoIsTaped = false;
  TextEditingController facultyController = TextEditingController();
  final GlobalKey<FormState> stepOneFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> stepTwoFormKey = GlobalKey<FormState>();
  TextEditingController universityController = TextEditingController();
  TextEditingController specializationController = TextEditingController();
  List<SignUpUniversityFacultySpecializationResponseBodyModel> specializations = [];
  SignUpUniversityFacultySpecializationResponseBodyModel faculty = SignUpUniversityFacultySpecializationResponseBodyModel(
    id: "",
    name: LocalizedTextModel(ar: "", en: ""),
  );
  SignUpUniversityFacultySpecializationResponseBodyModel university = SignUpUniversityFacultySpecializationResponseBodyModel(
    id: "",
    name: LocalizedTextModel(ar: "", en: ""),
  );

  Future<void> signUp() async {
    if (specializations.isNotEmpty && faculty.id.isNotEmpty && university.id.isNotEmpty) {
      if (policies) {
        emit(SignUpState.loading());
        String deviceId = await DeviceFingerprintHelper.getDeviceFingerprint();

        SignUpRequestModel request = SignUpRequestModel(
          deviceId: deviceId,
          civilIdPic: civilIdPic,
          gender: gender.trim(),
          faculty: faculty.id,
          password: password.trim(),
          university: university.id,
          email: email.toLowerCase().trim(),
          phone: (phoneNumberCode + phoneNumber).trim(),
          lastname: LocalizedTextModel(ar: lastNameAr.trim(), en: lastNameEn.trim()),
          firstname: LocalizedTextModel(ar: firstNameAr.trim(), en: firstNameEn.trim()),
          specializations: specializations.map((specialization) => specialization.id).toList(),
        );
        ApiResult<SignUpResponseModel> response = await _repo.signUp(request);
        response.when(
          success: (data) {
            emit(SignUpState.success(data));
          },
          failure: (message) {
            emit(SignUpState.failure(message.toString()));
          },
        );
      } else {
        "pleaseMakeSureThatYouAgreeToOurTermsFirst".tr().showToast;
      }
    } else {
      "pleaseMakeSureThatYouAlreadySelectedAUniversityFacultyAndSpecialization".tr().showToast;
    }
  }
}
