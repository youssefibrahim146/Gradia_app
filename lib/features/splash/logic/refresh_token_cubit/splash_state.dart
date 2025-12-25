part of 'splash_cubit.dart';

@freezed
class SplashState with _$SplashState {
  const factory SplashState.loading() = loading;

  const factory SplashState.success() = success;

  const factory SplashState.failure(String message) = failure;
}
