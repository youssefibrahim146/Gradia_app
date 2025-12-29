import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/shared/models/localized_text_model.dart';
import 'package:gradia/features/profile/data/models/update_profile_data_request_model.dart';
import 'package:gradia/features/profile/data/repos/profile_repo.dart';

part 'profile_edit_cubit.freezed.dart';
part 'profile_edit_state.dart';

class ProfileEditCubit extends Cubit<ProfileEditState> {
  final ProfileRepo _repo;

  ProfileEditCubit(this._repo) : super(ProfileEditState.initial());

  String? faculty;
  File? profilePic;
  String? lastNameAr;
  String? lastNameEn;
  String? university;
  String? firstNameAr;
  String? firstNameEn;
  bool isTaped = false;
  List<String>? specializations;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> updateProfileData() async {
    if (profilePic != null) {
      updatePic().then((isSuccess) => isSuccess ? updateData().then((isSuccess) => isSuccess ? emit(ProfileEditState.success(true)) : null) : null);
    } else {
      updateData().then((isSuccess) => isSuccess ? emit(ProfileEditState.success(true)) : null);
    }
  }

  Future<bool> updatePic() async {
    ApiResult<bool> picResponse = await _repo.updateProfilePic(profilePic!);
    picResponse.when(
      success: (data) async {
        return data;
      },
      failure: (message) {
        emit(ProfileEditState.failure(message));
        return false;
      },
    );
    return false;
  }

  Future<bool> updateData() async {
    UpdateProfileDataRequestModel request = UpdateProfileDataRequestModel(
      faculty: faculty,
      university: university,
      specializations: specializations,
      lastname: LocalizedTextModel(ar: lastNameAr, en: lastNameEn),
      firstname: LocalizedTextModel(ar: firstNameAr, en: firstNameEn),
    );
    ApiResult<bool> dataResponse = await _repo.updateProfileData(request);
    dataResponse.when(
      success: (data) {
        return data;
      },
      failure: (message) {
        emit(ProfileEditState.failure(message));
        return false;
      },
    );
    return false;
  }
}
