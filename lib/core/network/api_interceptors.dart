import 'package:dio/dio.dart';
import 'package:gradia/core/helpers/hive_helper.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    String token = HiveHelper.token?.accessToken ?? "";

    if (token.isNotEmpty) {
      //   options.headers['Authorization'] = 'Bearer $token';
      options.headers['token'] = 'Bearer $token';
    }

    super.onRequest(options, handler);
  }
}
