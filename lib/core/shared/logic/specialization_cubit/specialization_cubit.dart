import 'package:flutter_bloc/flutter_bloc.dart';

class SpecializationCubit extends Cubit<List<String>> {
  SpecializationCubit() : super([""]);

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

  void clearAndAddAll(List<String> specializations) => emit(specializations);

  void addSpecialization({String specialization = ""}) {
    List<String> newList = List<String>.from(state);
    newList.add(specialization);
    emit(newList);
  }

  void removeSpecialization() {
    final newList = List<String>.from(state);
    newList.removeLast();
    emit(newList);
  }
}
