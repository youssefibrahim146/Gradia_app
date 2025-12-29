part of 'home_banner_cubit.dart';

@freezed
class HomeBannerState with _$HomeBannerState {
  const factory HomeBannerState.loading() = loading;

  const factory HomeBannerState.success(List<BannerResponseDataModel> data) = success;

  const factory HomeBannerState.failure(String message) = failure;
}
