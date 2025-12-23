part of 'sign_up_cubit.dart';

@freezed
class SignUpState with _$SignUpState {
  const factory SignUpState.initial() = initial;

  const factory SignUpState.loading() = loading;

  const factory SignUpState.success(SignUpResponseModel data) = success;

  const factory SignUpState.failure(String message) = failure;
}
