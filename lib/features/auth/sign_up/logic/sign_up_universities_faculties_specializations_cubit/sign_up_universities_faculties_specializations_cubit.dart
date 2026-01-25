import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_university_faculty_specialization_response_body_model.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_university_faculty_specialization_response_model.dart';
import 'package:gradia/features/auth/sign_up/data/repos/sign_up_repo.dart';

part 'sign_up_universities_faculties_specializations_cubit.freezed.dart';
part 'sign_up_universities_faculties_specializations_state.dart';

class SignUpUniversitiesFacultiesSpecializationsCubit extends Cubit<SignUpUniversitiesFacultiesSpecializationsState> {
  final SignUpRepo _repo;

  SignUpUniversitiesFacultiesSpecializationsCubit(this._repo) : super(const SignUpUniversitiesFacultiesSpecializationsState.loading()) {
    getData();
  }

  List<SignUpUniversityFacultySpecializationResponseBodyModel>? faculties, universities, specializations;

  Future<void> getData([String? universityId, String? facultyId]) async {
    ApiResult<SignUpUniversityFacultySpecializationResponseModel> response = await _repo.getUniversitiesFacultiesSpecializations(universityId, facultyId);
    response.when(
      success: (data) {
        if (universityId == null && facultyId == null) {
          universities = data.data;
        } else if (universityId != null && facultyId == null) {
          faculties = data.data;
        } else {
          specializations = data.data;
        }
        emit(SignUpUniversitiesFacultiesSpecializationsState.success(universities: universities, faculties: faculties, specializations: specializations));
      },
      failure: (message) {
        emit(SignUpUniversitiesFacultiesSpecializationsState.failure(message.toString()));
      },
    );
  }
}
