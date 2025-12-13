import 'package:dio/dio.dart' show Dio;

import 'package:get_it/get_it.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/dio_consumer.dart';
import 'package:gradia/features/sign_up/data/repo/sign_up_repo.dart';
import 'package:gradia/features/sign_up/presentation/view_model/sign_up_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(dio: Dio()));

  // repositories
  sl.registerLazySingleton(() => SignUpRepo(api: sl<ApiConsumer>()));

  // cubits
  sl.registerFactory(() => SignUpCubit(sl()));
}
