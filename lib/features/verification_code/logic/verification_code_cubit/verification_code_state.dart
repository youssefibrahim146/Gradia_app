part of 'verification_code_cubit.dart';

@freezed
class VerificationCodeState with _$VerificationCodeState {
  const factory VerificationCodeState.initial() = initial;

  const factory VerificationCodeState.loading() = loading;

  const factory VerificationCodeState.success(VerificationCodeResponseModel data) = success;

  const factory VerificationCodeState.failure(String message) = failure;
}
