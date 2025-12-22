import 'package:dio/dio.dart' show Dio;
import 'package:get_it/get_it.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/dio_consumer.dart';
import 'package:gradia/features/explore_courses/data/repo/explore_courses_repo.dart';
import 'package:gradia/features/explore_courses/presentation/view_model/explore_course_cubit.dart';
import 'package:gradia/features/forget_password/data/repo/forget_password_repo.dart';
import 'package:gradia/features/forget_password/presentation/view_model/forget_password_cubit.dart';
import 'package:gradia/features/login/data/repos/login_repo.dart';
import 'package:gradia/features/login/logic/login_cubit/login_cubit.dart';
import 'package:gradia/features/new_password/data/repo/new_password_repo.dart';
import 'package:gradia/features/new_password/presentation/view_model/new_password_cubit.dart';
import 'package:gradia/features/sign_up/data/repo/sign_up_repo.dart';
import 'package:gradia/features/sign_up/presentation/view_model/sign_up_cubit.dart';
import 'package:gradia/features/verification_code/data/repo/verification_code_repo.dart';
import 'package:gradia/features/verification_code/presentation/view_model/verification_code_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(dio: Dio()));

  // repositories
  sl.registerLazySingleton(() => SignUpRepo(api: sl<ApiConsumer>()));
  sl.registerLazySingleton(() => LoginRepo(api: sl<ApiConsumer>()));
  sl.registerLazySingleton(() => ExploreCoursesRepo(api: sl<ApiConsumer>()));

  // cubits
  sl.registerFactory(() => SignUpCubit(sl()));
  sl.registerFactory(() => LoginCubit(sl()));
  sl.registerFactory(() => ExploreCoursesCubit(repo: sl()));
}
