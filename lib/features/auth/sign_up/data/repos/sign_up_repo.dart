import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_request_model.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_response_model.dart';

class SignUpRepo {
  final ApiConsumer _api;

  SignUpRepo(this._api);

  Future<ApiResult<SignUpResponseModel>> signUp(SignUpRequestModel request) async {
    try {
      final response = await _api.post(EndPoint.signUp, data: request.toFormData(), isFromData: true);

      SignUpResponseModel verificationCodeResponse = SignUpResponseModel.fromJson(response);
      return ApiResult.success(verificationCodeResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
