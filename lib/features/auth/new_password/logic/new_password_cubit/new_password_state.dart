part of 'new_password_cubit.dart';

@freezed
class NewPasswordState with _$NewPasswordState {
  const factory NewPasswordState.initial() = initial;

  const factory NewPasswordState.loading() = loading;

  const factory NewPasswordState.success(NewPasswordResponseModel data) = success;

  const factory NewPasswordState.failure(String message) = failure;
}
