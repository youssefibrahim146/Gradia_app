import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gradia/features/new_password/data/model/new_password_request_model.dart';

import 'package:gradia/features/new_password/data/repo/new_password_repo.dart';
import 'package:gradia/features/new_password/presentation/view_model/new_password_state.dart';

class NewPasswordCubit extends Cubit<NewPasswordState> {
  final NewPasswordRepo repo;

  NewPasswordCubit(this.repo) : super(const NewPasswordState.initial());

  Future<void> newPassword(NewPasswordRequestModel request) async {
    emit(const NewPasswordState.loading());
    try {
      final response = await repo.newPassword(request);
      emit(NewPasswordState.success(response));
    } catch (e) {
      emit(NewPasswordState.error(e.toString()));
    }
  }
}
