import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/certificate/data/model/certificaties_model.dart';

class CertificatiesRepo {
  final ApiConsumer api;

  CertificatiesRepo({required this.api});

  Future<CertificatiesModel> getCertificaties() async {
    try {
      final response = await api.get(EndPoint.certificate);

      return CertificatiesModel.fromJson(response);
    } on ServerException catch (e) {
      throw Exception(e.errModel.message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
