import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/end_ponits.dart';

import 'package:gradia/features/new_password/data/model/new_password_request_model.dart';
import 'package:gradia/features/new_password/data/model/new_password_respons_model.dart';

class NewPasswordRepo {
  final ApiConsumer api;

  NewPasswordRepo({required this.api});

  Future<NewPasswordResponsModel> newPassword(NewPasswordRequestModel request) async {
    try {
      final response = await api.put(EndPoint.newpassword, data: request.toJson());

      return NewPasswordResponsModel.fromJson(response);
    } on ServerException catch (e) {
      throw Exception(e.errModel.message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
