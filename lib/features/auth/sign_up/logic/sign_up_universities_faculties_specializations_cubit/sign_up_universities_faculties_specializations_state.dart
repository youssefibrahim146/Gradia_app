part of 'sign_up_universities_faculties_specializations_cubit.dart';

@freezed
class SignUpUniversitiesFacultiesSpecializationsState with _$SignUpUniversitiesFacultiesSpecializationsState {
  const factory SignUpUniversitiesFacultiesSpecializationsState.loading() = loading;

  const factory SignUpUniversitiesFacultiesSpecializationsState.success({
    List<SignUpUniversityFacultySpecializationResponseBodyModel>? faculties,
    List<SignUpUniversityFacultySpecializationResponseBodyModel>? universities,
    List<SignUpUniversityFacultySpecializationResponseBodyModel>? specializations,
  }) = success;

  const factory SignUpUniversitiesFacultiesSpecializationsState.failure(String message) = failure;
}
