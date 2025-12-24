part of 'refresh_token_cubit.dart';

@freezed
class RefreshTokenState with _$RefreshTokenState {
  const factory RefreshTokenState.loading() = loading;

  const factory RefreshTokenState.success() = success;

  const factory RefreshTokenState.failure(String message) = failure;
}
