import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/auth/forget_password/data/models/forget_password_request_model.dart';
import 'package:gradia/features/auth/forget_password/data/models/forget_password_response_model.dart';
import 'package:gradia/features/auth/forget_password/data/repos/forget_password_repo.dart';

part 'forget_password_cubit.freezed.dart';
part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final ForgetPasswordRepo _repo;

  ForgetPasswordCubit(this._repo) : super(ForgetPasswordState.initial());

  String email = "";
  bool isTaped = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> forgetPassword() async {
    emit(ForgetPasswordState.loading());

    ForgetPasswordRequestModel request = ForgetPasswordRequestModel(email: email.toLowerCase().trim());
    ApiResult<ForgetPasswordResponseModel> response = await _repo.forgetPassword(request);
    response.when(
      success: (data) {
        emit(ForgetPasswordState.success(data));
      },
      failure: (message) {
        emit(ForgetPasswordState.failure(message.toString()));
      },
    );
  }
}
