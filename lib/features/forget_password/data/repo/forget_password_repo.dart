import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/end_ponits.dart';
import 'package:gradia/features/forget_password/data/model/forget_password_request_model.dart';
import 'package:gradia/features/forget_password/data/model/forget_password_response_model.dart';

class ForgetPasswordRepo {
  final ApiConsumer api;

  ForgetPasswordRepo({required this.api});

  Future<ForgetPasswordResponseModel> forgetPassword(
    ForgetPasswordRequestModel request,
  ) async {
    try {
      final response = await api.patch(
        EndPoint.forgetPassword,
        data: request.toJson(),
      );

      return ForgetPasswordResponseModel.fromJson(response);
    } on ServerException catch (e) {
      throw Exception(e.errModel.message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
