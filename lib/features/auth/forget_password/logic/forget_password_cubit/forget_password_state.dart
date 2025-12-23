part of 'forget_password_cubit.dart';

@freezed
class ForgetPasswordState with _$ForgetPasswordState {
  const factory ForgetPasswordState.initial() = initial;

  const factory ForgetPasswordState.loading() = loading;

  const factory ForgetPasswordState.success(ForgetPasswordResponseModel data) = success;

  const factory ForgetPasswordState.failure(String message) = failure;
}
