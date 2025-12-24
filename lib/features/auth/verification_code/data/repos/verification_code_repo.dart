import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/auth/verification_code/data/models/verification_code_request_model.dart';
import 'package:gradia/features/auth/verification_code/data/models/verification_code_response_model.dart';

class VerificationCodeRepo {
  final ApiConsumer _api;

  VerificationCodeRepo(this._api);

  Future<ApiResult<VerificationCodeResponseModel>> verifyCode(VerificationCodeRequestModel request) async {
    try {
      final response = await _api.patch(EndPoint.verification, data: request.toJson());

      VerificationCodeResponseModel verificationCodeResponse = VerificationCodeResponseModel.fromJson(response);
      return ApiResult.success(verificationCodeResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
