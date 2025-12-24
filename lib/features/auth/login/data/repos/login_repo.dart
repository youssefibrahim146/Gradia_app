import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/core/shared/models/user_token_model.dart';
import 'package:gradia/features/auth/login/data/models/login_request_model.dart';
import 'package:gradia/features/auth/login/data/models/login_response_model.dart';

class LoginRepo {
  final ApiConsumer _api;

  LoginRepo(this._api);

  Future<ApiResult<LoginResponseModel>> login(LoginRequestModel request) async {
    try {
      final response = await _api.put(EndPoint.login, data: request.toJson());
      UserTokenModel userToken = UserTokenModel.fromJson(response);
      HiveHelper.saveToken(userToken);
      LoginResponseModel loginResponse = LoginResponseModel.fromJson(response);
      return ApiResult.success(loginResponse);
    } on ServerException catch (e, s) {
      print(s);
      return ApiResult.failure(e.errModel.message);
    } catch (e, s) {
      print(s);
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
