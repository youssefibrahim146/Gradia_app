import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/home/data/models/banner_response_data_model.dart';
import 'package:gradia/features/home/data/models/banner_response_model.dart';
import 'package:gradia/features/home/data/repos/home_repo.dart';

part 'home_banner_cubit.freezed.dart';
part 'home_banner_state.dart';

class HomeBannerCubit extends Cubit<HomeBannerState> {
  final HomeRepo _repo;

  HomeBannerCubit(this._repo) : super(const HomeBannerState.loading()) {
    getBanners();
  }

  Future<void> getBanners() async {
    ApiResult<BannerResponseModel> result = await _repo.getBanners();

    result.when(success: (data) => emit(HomeBannerState.success(data.data)), failure: (message) => emit(HomeBannerState.failure(message)));
  }
}
