import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/login/data/model/login_request_model.dart';
import 'package:gradia/features/login/data/repo/login_repo.dart';
import 'package:gradia/features/login/presentation/view_model/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo repo;

  LoginCubit(this.repo) : super(const LoginState.initial());

  Future<void> login(LoginRequestModel request) async {
    emit(const LoginState.loading());
    try {
      final response = await repo.login(request);
      emit(LoginState.success(response));
    } catch (e) {
      emit(LoginState.error(e.toString()));
    }
  }
}
