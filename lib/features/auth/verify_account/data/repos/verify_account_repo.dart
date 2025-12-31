import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/auth/verify_account/data/models/verify_account_response_data_model.dart';

class VerifyAccountRepo {
  final ApiConsumer _api;

  VerifyAccountRepo(this._api);

  Future<ApiResult<VerifyAccountResponseModel>> sendVerificationCode(String email) async {
    try {
      final response = await _api.patch(EndPoint.resend, data: {"email": email});

      VerifyAccountResponseModel verifyAccountResponse = VerifyAccountResponseModel.fromJson(response);
      return ApiResult.success(verifyAccountResponse);
    } on ServerException catch (e, s) {
      print(s);
      return ApiResult.failure(e.errModel.message);
    } catch (e, s) {
      print(s);
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
