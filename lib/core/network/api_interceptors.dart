import 'package:dio/dio.dart';
import 'package:gradia/core/helpers/cache_helper.dart';
import 'package:gradia/core/network/end_ponits.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = CacheHelper().getData(key: ApiKey.token);

    if (token != null && token.isNotEmpty) {
      //   options.headers['Authorization'] = 'Bearer $token';
      options.headers['token'] = 'beaerer $token';
    }

    super.onRequest(options, handler);
  }
}
