import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/helpers/extensions.dart';

part 'sign_up_step_cubit.freezed.dart';
part 'sign_up_step_state.dart';

class SignUpStepCubit extends Cubit<SignUpStepState> {
  SignUpStepCubit() : super(SignUpStepState.stepOne());

  void changeStep() => emit(SignUpStepState.stepTwo());

  void checkForPop(BuildContext context) {
    if (state is stepTwo) {
      emit(SignUpStepState.stepOne());
    } else {
      context.pushReplacementNamed(StringRoute.login);
    }
  }
}
