import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/splash/data/models/refresh_token_request_model.dart';
import 'package:gradia/features/splash/data/models/refresh_token_response_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_model.dart';

class SplashRepo {
  final ApiConsumer _api;

  SplashRepo(this._api);

  Future<ApiResult<RefreshTokenResponseModel>> refreshToken(RefreshTokenRequestModel request) async {
    try {
      final response = await _api.patch(EndPoint.refreshToken, data: request.toJson());

      RefreshTokenResponseModel refreshTokenResponse = RefreshTokenResponseModel.fromJson(response);
      return ApiResult.success(refreshTokenResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }

  Future<ApiResult<UserProfileResponseModel>> userProfile() async {
    try {
      final response = await _api.get(EndPoint.userProfile);

      UserProfileResponseModel userProfileResponse = UserProfileResponseModel.fromJson(response);
      return ApiResult.success(userProfileResponse);
    } on ServerException catch (e, s) {
      print(s);
      return ApiResult.failure(e.errModel.message);
    } catch (e, s) {
      print(s);
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
