import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/end_ponits.dart';
import 'package:gradia/features/login/data/model/login_request_model.dart';
import 'package:gradia/features/login/data/model/login_response_model.dart';

class LoginRepo {
  final ApiConsumer api;

  LoginRepo({required this.api});

  Future<LoginResponseModel> login(LoginRequestModel request) async {
    try {
      final response = await api.put(EndPoint.login, data: request.toJson());

      return LoginResponseModel.fromJson(response);
    } on ServerException catch (e) {
      throw Exception(e.errModel.message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
