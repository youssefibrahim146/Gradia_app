import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/auth/new_password/data/model/new_password_request_model.dart';
import 'package:gradia/features/auth/new_password/data/model/new_password_respons_model.dart';
import 'package:gradia/features/auth/new_password/data/repo/new_password_repo.dart';

part 'new_password_cubit.freezed.dart';
part 'new_password_state.dart';

class NewPasswordCubit extends Cubit<NewPasswordState> {
  final String otp, email;
  final NewPasswordRepo _repo;

  NewPasswordCubit(this._repo, {required this.otp, required this.email}) : super(NewPasswordState.initial());

  bool isTaped = false;
  String password = "";
  String repassword = "";
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> newPassword() async {
    emit(NewPasswordState.loading());
    NewPasswordRequestModel request = NewPasswordRequestModel(otp: otp, email: email.toLowerCase().trim(), password: password.trim(), repassword: repassword.trim());
    ApiResult<NewPasswordResponseModel> response = await _repo.newPassword(request);
    response.when(
      success: (data) {
        emit(NewPasswordState.success(data));
      },
      failure: (message) {
        emit(NewPasswordState.failure(message.toString()));
      },
    );
  }
}
