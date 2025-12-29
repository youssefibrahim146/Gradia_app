import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/features/certificate/data/model/certificaties_model.dart';
part 'certificaties_state.freezed.dart';

@freezed
class CertificatiesState with _$CertificatiesState {
  const factory CertificatiesState.initial() = _Initial;

  const factory CertificatiesState.loading() = _Loading;

  const factory CertificatiesState.success({required CertificatiesModel data}) =
      _Success;

  const factory CertificatiesState.error({required String message}) = _Error;
}
