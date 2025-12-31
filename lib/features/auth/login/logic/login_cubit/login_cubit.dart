import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/helpers/device_fingerprint_healper.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/auth/login/data/models/login_request_model.dart';
import 'package:gradia/features/auth/login/data/models/login_response_model.dart';
import 'package:gradia/features/auth/login/data/repos/login_repo.dart';

part 'login_cubit.freezed.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _repo;

  LoginCubit(this._repo) : super(LoginState.initial());

  String email = "";
  String password = "";
  bool isTaped = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> login() async {
    emit(LoginState.loading());
    String deviceId = await DeviceFingerprintHelper.getDeviceFingerprint();
    LoginRequestModel request = LoginRequestModel(email: email.toLowerCase().trim(), password: password.trim(), deviceId: deviceId);
    ApiResult<LoginResponseModel> response = await _repo.login(request);
    response.when(
      success: (data) {
        emit(LoginState.success(data));
      },
      failure: (message) {
        emit(LoginState.failure(message.toString()));
      },
    );
  }
}
