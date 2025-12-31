import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/helpers/device_fingerprint_healper.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/shared/models/localized_text_model.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_request_model.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_response_model.dart';
import 'package:gradia/features/auth/sign_up/data/repos/sign_up_repo.dart';

part 'sign_up_cubit.freezed.dart';
part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRepo _repo;

  SignUpCubit(this._repo) : super(SignUpState.initial());

  File? civilIdPic;
  String email = "";
  String faculty = "";
  String password = "";
  bool policies = false;
  String gender = "male";
  String repassword = "";
  String lastNameAr = "";
  String lastNameEn = "";
  String university = "";
  String phoneNumber = "";
  String firstNameAr = "";
  String firstNameEn = "";
  String phoneNumberCode = "";
  bool stepOneIsTaped = false;
  bool stepTwoIsTaped = false;
  List<String> specializations = [""];
  final GlobalKey<FormState> stepOneFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> stepTwoFormKey = GlobalKey<FormState>();

  Future<void> signUp() async {
    if (policies) {
      emit(SignUpState.loading());
      String deviceId = await DeviceFingerprintHelper.getDeviceFingerprint();

      SignUpRequestModel request = SignUpRequestModel(
        deviceId: deviceId,
        civilIdPic: civilIdPic,
        gender: gender.trim(),
        faculty: faculty.trim(),
        password: password.trim(),
        university: university.trim(),
        specializations: specializations,
        email: email.toLowerCase().trim(),
        phone: (phoneNumberCode + phoneNumber).trim(),
        lastname: LocalizedTextModel(ar: lastNameAr.trim(), en: lastNameEn.trim()),
        firstname: LocalizedTextModel(ar: firstNameAr.trim(), en: firstNameEn.trim()),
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
      "PLease make sure that you agree to out terms first".showToast;
    }
  }
}
