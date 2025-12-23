import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpSpecializationCubit extends Cubit<List<String>> {
  SignUpSpecializationCubit() : super([""]);

  List<String> specializationHints = [
    "Computer Science",
    "Chemical Engineering",
    "Electrical Engineering",
    "Mechanical Engineering",
    "Materials Science & Engineering",
    "Materials Science & Engineering",
    "Management Science & Engineering",
    "Civil & Environmental Engineering",
    "Civil & Environmental Engineering",
  ];

  void addSpecialization() {
    List<String> newList = List<String>.from(state);
    newList.add("");
    emit(newList);
  }

  void removeSpecialization() {
    final newList = List<String>.from(state);
    newList.removeLast();
    emit(newList);
  }
}
