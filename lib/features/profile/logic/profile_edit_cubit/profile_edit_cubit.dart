import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/shared/models/localized_text_model.dart';
import 'package:gradia/features/profile/data/models/update_profile_data_request_model.dart';
import 'package:gradia/features/profile/data/repos/profile_repo.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_profile_pic_model.dart';

part 'profile_edit_cubit.freezed.dart';
part 'profile_edit_state.dart';

class ProfileEditCubit extends Cubit<ProfileEditState> {
  final ProfileRepo _repo;

  ProfileEditCubit(this._repo) : super(ProfileEditState.initial());

  File? profilePic;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void setTaped(bool value) => emit(state.copyWith(isTaped: value));

  void setFaculty(String value) => emit(state.copyWith(faculty: value));

  void setUniversity(String value) => emit(state.copyWith(university: value));

  void setFirstNameAr(String value) => emit(state.copyWith(lastNameAr: value));

  void setFirstNameEn(String value) => emit(state.copyWith(lastNameEn: value));

  void setLastNameAr(String value) => emit(state.copyWith(firstNameAr: value));

  void setLastNameEn(String value) => emit(state.copyWith(firstNameEn: value));

  void setSpecializations(List<String> value) => emit(state.copyWith(specializations: value));

  Future<void> updateProfileData() async {
    emit(state.copyWith(isLoading: true));
    if (profilePic != null) {
      updatePic().then((isSuccess) => isSuccess ? updateData().then((isSuccess) => isSuccess ? emit(state.copyWith(isLoading: false, isSuccess: true)) : null) : null);
    } else {
      updateData().then((isSuccess) => isSuccess ? emit(state.copyWith(isLoading: false, isSuccess: true)) : null);
    }
  }

  Future<bool> updatePic() async {
    ApiResult<UserProfileResponseDataProfilePicModel> picResponse = await _repo.updateProfilePic(profilePic!);
    picResponse.when(
      success: (data) async {
        emit(state.copyWith(errorMessage: null, isSuccess: true, isLoading: false, newProfilePic: data));
        return true;
      },
      failure: (message) {
        emit(state.copyWith(isLoading: false, isSuccess: false, errorMessage: message));
        return false;
      },
    );
    return false;
  }

  Future<bool> updateData() async {
    UpdateProfileDataRequestModel request = UpdateProfileDataRequestModel(
      faculty: state.faculty?.trim(),
      university: state.university?.trim(),
      specializations: state.specializations,
      lastname: ((state.lastNameAr?.trim() == null || state.lastNameAr!.trim().isEmpty) && (state.lastNameEn?.trim() == null || state.lastNameEn!.trim().isEmpty))
          ? null
          : LocalizedTextModel(ar: state.lastNameAr?.trim(), en: state.lastNameEn?.trim()),
      firstname: ((state.firstNameAr?.trim() == null || state.firstNameAr!.trim().isEmpty) && (state.firstNameEn?.trim() == null || state.firstNameEn!.trim().isEmpty))
          ? null
          : LocalizedTextModel(ar: state.firstNameAr?.trim(), en: state.firstNameEn?.trim()),
    );
    ApiResult<bool> dataResponse = await _repo.updateProfileData(request);
    dataResponse.when(
      success: (data) {
        emit(state.copyWith(errorMessage: null, isSuccess: true, isLoading: false));
        return data;
      },
      failure: (message) {
        emit(state.copyWith(isLoading: false, isSuccess: false, errorMessage: message));
        return false;
      },
    );
    return false;
  }

  void backToInit() => emit(ProfileEditState.initial());
}
