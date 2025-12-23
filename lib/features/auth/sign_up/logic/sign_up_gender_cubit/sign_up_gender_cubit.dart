import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpGenderCubit extends Cubit<String> {
  SignUpGenderCubit() : super("male");

  void changeGender(String gender) {
    emit(gender);
  }
}
