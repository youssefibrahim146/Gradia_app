import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/auth/verify_account/data/models/verify_account_response_data_model.dart';
import 'package:gradia/features/auth/verify_account/data/repos/verify_account_repo.dart';

part 'verify_account_cubit.freezed.dart';
part 'verify_account_state.dart';

class VerifyAccountCubit extends Cubit<VerifyAccountState> {
  final VerifyAccountRepo _repo;

  VerifyAccountCubit(this._repo) : super(VerifyAccountState.initial());

  String email = "";
  bool isTaped = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> sendCode() async {
    emit(VerifyAccountState.loading());
    ApiResult<VerifyAccountResponseModel> response = await _repo.sendVerificationCode(email.toLowerCase().trim());
    response.when(
      success: (_) {
        emit(VerifyAccountState.success());
      },
      failure: (message) {
        emit(VerifyAccountState.failure(message.toString()));
      },
    );
  }
}
