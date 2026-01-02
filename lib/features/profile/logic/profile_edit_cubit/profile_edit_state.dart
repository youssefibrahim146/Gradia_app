part of 'profile_edit_cubit.dart';

@freezed
class ProfileEditState with _$ProfileEditState {
  factory ProfileEditState.initial() => ProfileEditState(isLoading: false, isSuccess: false, isTaped: false);

  const factory ProfileEditState({
    bool? isTaped,
    String? faculty,
    bool? isLoading,
    bool? isSuccess,
    String? university,
    String? lastNameAr,
    String? lastNameEn,
    String? firstNameAr,
    String? firstNameEn,
    String? errorMessage,
    List<String>? specializations,
    UserProfileResponseDataProfilePicModel? newProfilePic,
  }) = _ProfileEditState;
}
