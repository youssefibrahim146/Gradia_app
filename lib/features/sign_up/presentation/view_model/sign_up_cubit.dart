import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/sign_up/data/models/sign_up_request_model.dart';
import 'package:gradia/features/sign_up/data/repos/sign_up_repo.dart';

import 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRepo repo;

  SignUpRequestModel? step1Data;

  SignUpCubit(this.repo) : super(const SignUpState.initial());

  void saveStep1Data(SignUpRequestModel request) {
    step1Data = request;
  }

  Future<void> signUp(SignUpRequestModel request) async {
    emit(const SignUpState.loading());
    try {
      final response = await repo.signUp(request);
      emit(SignUpState.success(response));
    } catch (e) {
      emit(SignUpState.error(e.toString()));
    }
  }
}
