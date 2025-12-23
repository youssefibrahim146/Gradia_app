import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/helpers/api_result.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/auth/login/data/models/login_request_model.dart';
import 'package:gradia/features/auth/login/data/models/login_response_model.dart';

class LoginRepo {
  final ApiConsumer api;

  LoginRepo({required this.api});

  Future<ApiResult<LoginResponseModel>> login(LoginRequestModel request) async {
    try {
      final response = await api.put(EndPoint.login, data: request.toJson());

      LoginResponseModel loginResponse = LoginResponseModel.fromJson(response);
      return ApiResult.success(loginResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
