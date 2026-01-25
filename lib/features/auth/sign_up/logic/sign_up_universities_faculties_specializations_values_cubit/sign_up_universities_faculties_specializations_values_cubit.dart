import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_university_faculty_specialization_values_model.dart';

class SignUpUniversitiesFacultiesSpecializationsValuesCubit extends Cubit<SignUpUniversityFacultySpecializationValuesModel> {
  SignUpUniversitiesFacultiesSpecializationsValuesCubit() : super(SignUpUniversityFacultySpecializationValuesModel());

  void updateUniversity(String university) {
    emit(SignUpUniversityFacultySpecializationValuesModel(university: state.university));
  }

  void updateFaculty(String faculty) {
    emit(SignUpUniversityFacultySpecializationValuesModel(university: state.university, faculty: faculty));
  }

  void updateSpecialization(List<String> specialization) {
    emit(SignUpUniversityFacultySpecializationValuesModel(university: state.university, faculty: state.faculty, specialization: specialization));
  }
}
