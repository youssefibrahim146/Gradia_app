part of 'verify_account_cubit.dart';

@freezed
class VerifyAccountState with _$VerifyAccountState {
  const factory VerifyAccountState.initial() = initial;

  const factory VerifyAccountState.loading() = loading;

  const factory VerifyAccountState.success() = success;

  const factory VerifyAccountState.failure(String message) = failure;
}
