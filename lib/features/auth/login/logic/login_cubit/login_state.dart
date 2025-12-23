part of 'login_cubit.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = initial;

  const factory LoginState.loading() = loading;

  const factory LoginState.success(LoginResponseModel data) = success;

  const factory LoginState.failure(String message) = failure;
}
