import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/dio_consumer.dart';
import 'package:gradia/features/auth/forget_password/data/repos/forget_password_repo.dart';
import 'package:gradia/features/auth/forget_password/logic/forget_password_cubit/forget_password_cubit.dart';
import 'package:gradia/features/auth/login/data/repos/login_repo.dart';
import 'package:gradia/features/auth/login/logic/login_cubit/login_cubit.dart';
import 'package:gradia/features/auth/new_password/data/repo/new_password_repo.dart';
import 'package:gradia/features/auth/new_password/logic/new_password_cubit/new_password_cubit.dart';
import 'package:gradia/features/auth/sign_up/data/repos/sign_up_repo.dart';
import 'package:gradia/features/auth/sign_up/presentation/view_model/sign_up_cubit.dart';
import 'package:gradia/features/auth/verification_code/data/models/verification_code_request_model.dart';
import 'package:gradia/features/auth/verification_code/data/repos/verification_code_repo.dart';
import 'package:gradia/features/auth/verification_code/logic/verification_code_cubit/verification_code_cubit.dart';
import 'package:gradia/features/explore_courses/data/repo/explore_courses_repo.dart';
import 'package:gradia/features/explore_courses/presentation/view_model/explore_course_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(dio: Dio()));

  // repositories
  sl.registerLazySingleton(() => LoginRepo(api: sl<ApiConsumer>()));
  sl.registerLazySingleton(() => SignUpRepo(api: sl<ApiConsumer>()));
  sl.registerLazySingleton(() => NewPasswordRepo(api: sl<ApiConsumer>()));
  sl.registerLazySingleton(() => ForgetPasswordRepo(api: sl<ApiConsumer>()));
  sl.registerLazySingleton(() => ExploreCoursesRepo(api: sl<ApiConsumer>()));
  sl.registerLazySingleton(() => VerificationCodeRepo(api: sl<ApiConsumer>()));

  // cubits
  sl.registerFactory(() => LoginCubit(sl()));
  sl.registerFactory(() => SignUpCubit(sl()));
  sl.registerFactory(() => ForgetPasswordCubit(sl()));
  sl.registerFactory(() => ExploreCoursesCubit(repo: sl()));
  sl.registerFactoryParam<VerificationCodeCubit, String, void>((email, _) => VerificationCodeCubit(sl(), email));
  sl.registerFactoryParam<NewPasswordCubit, VerificationCodeRequestModel, void>(
    (verificationCodeRequest, _) => NewPasswordCubit(sl(), otp: verificationCodeRequest.otp, email: verificationCodeRequest.email),
  );
}
