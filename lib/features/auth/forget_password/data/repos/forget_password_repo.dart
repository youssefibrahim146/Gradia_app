import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/helpers/api_result.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/auth/forget_password/data/models/forget_password_request_model.dart';
import 'package:gradia/features/auth/forget_password/data/models/forget_password_response_model.dart';

class ForgetPasswordRepo {
  final ApiConsumer api;

  ForgetPasswordRepo({required this.api});

  Future<ApiResult<ForgetPasswordResponseModel>> forgetPassword(ForgetPasswordRequestModel request) async {
    try {
      final response = await api.patch(EndPoint.forgetPassword, data: request.toJson());

      ForgetPasswordResponseModel forgetPasswordResponse = ForgetPasswordResponseModel.fromJson(response);
      return ApiResult.success(forgetPasswordResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
