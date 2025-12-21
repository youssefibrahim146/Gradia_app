import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gradia/features/verification_code/data/model/verification_code_request_model.dart';
import 'package:gradia/features/verification_code/data/repo/verification_code_repo.dart';
import 'package:gradia/features/verification_code/presentation/view_model/verification_code_state.dart';

class VerificationCodeCubit extends Cubit<VerificationCodeState> {
  final VerificationCodeRepo repo;

  VerificationCodeCubit(this.repo) : super(const VerificationCodeState.initial());

  Future<void> verifyCode(VerificationCodeRequestModel request) async {
    emit(const VerificationCodeState.loading());
    try {
      final response = await repo.verifyCode(request);
      emit(VerificationCodeState.success(response));
    } catch (e) {
      emit(VerificationCodeState.error(e.toString()));
    }
  }
}
