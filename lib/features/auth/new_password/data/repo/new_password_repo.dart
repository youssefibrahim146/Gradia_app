import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/auth/new_password/data/model/new_password_request_model.dart';
import 'package:gradia/features/auth/new_password/data/model/new_password_respons_model.dart';

class NewPasswordRepo {
  final ApiConsumer _api;

  NewPasswordRepo(this._api);

  Future<ApiResult<NewPasswordResponseModel>> newPassword(NewPasswordRequestModel request) async {
    try {
      final response = await _api.put(EndPoint.newPassword, data: request.toJson());

      NewPasswordResponseModel newPasswordResponse = NewPasswordResponseModel.fromJson(response);
      return ApiResult.success(newPasswordResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
