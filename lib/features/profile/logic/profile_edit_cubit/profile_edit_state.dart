part of 'profile_edit_cubit.dart';

@freezed
class ProfileEditState with _$ProfileEditState {
  const factory ProfileEditState.initial() = initial;

  const factory ProfileEditState.loading() = loading;

  const factory ProfileEditState.success(bool isSuccess) = success;

  const factory ProfileEditState.failure(String message) = failure;
}
