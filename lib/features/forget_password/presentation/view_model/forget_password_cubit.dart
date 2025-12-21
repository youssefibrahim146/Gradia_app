import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/forget_password/data/model/forget_password_request_model.dart';
import 'package:gradia/features/forget_password/data/repo/forget_password_repo.dart';
import 'package:gradia/features/forget_password/presentation/view_model/forget_password_state.dart';




class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final ForgetPasswordRepo repo;

  ForgetPasswordCubit(this.repo) : super(const ForgetPasswordState.initial());

  Future<void> forgetPassword(ForgetPasswordRequestModel request) async {
    emit(const ForgetPasswordState.loading());
    try {
      final response = await repo.forgetPassword(request);
      emit(ForgetPasswordState.success(response));
    } catch (e) {
      emit(ForgetPasswordState.error(e.toString()));
    }
  }
}
