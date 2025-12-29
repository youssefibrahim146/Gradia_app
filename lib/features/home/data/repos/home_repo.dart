import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/home/data/models/banner_response_model.dart';

class HomeRepo {
  final ApiConsumer _api;

  HomeRepo(this._api);

  Future<ApiResult<BannerResponseModel>> getBanners() async {
    try {
      final response = await _api.get(EndPoint.banner);

      BannerResponseModel bannerResponse = BannerResponseModel.fromJson(response);
      return ApiResult.success(bannerResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
