import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/certificate/data/repo/certificaties_repo.dart';
import 'package:gradia/features/certificate/logic/certificaties_state.dart';

class CertificatiesCubit extends Cubit<CertificatiesState> {
  final CertificatiesRepo repo;

  CertificatiesCubit({required this.repo})
    : super(const CertificatiesState.initial());
  Future<void> getCertificaties() async {
    emit(const CertificatiesState.loading());

    try {
      final result = await repo.getCertificaties();

      emit(CertificatiesState.success(data: result));
    } catch (e) {
      emit(CertificatiesState.error(message: e.toString()));
    }
  }
}
