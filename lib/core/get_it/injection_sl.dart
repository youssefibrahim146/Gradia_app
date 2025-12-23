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
import 'package:gradia/features/auth/sign_up/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_gender_cubit/sign_up_gender_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_select_file_cubit/sign_up_select_file_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_specialization_cubit/sign_up_specialization_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_step_cubit/sign_up_step_cubit.dart';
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
  sl.registerLazySingleton(() => LoginRepo(sl<ApiConsumer>()));
  sl.registerLazySingleton(() => SignUpRepo(sl<ApiConsumer>()));
  sl.registerLazySingleton(() => NewPasswordRepo(sl<ApiConsumer>()));
  sl.registerLazySingleton(() => ForgetPasswordRepo(sl<ApiConsumer>()));
  sl.registerLazySingleton(() => VerificationCodeRepo(sl<ApiConsumer>()));
  sl.registerLazySingleton(() => ExploreCoursesRepo(api: sl<ApiConsumer>()));

  // cubits
  sl.registerFactory(() => LoginCubit(sl()));
  sl.registerFactory(() => SignUpCubit(sl()));
  sl.registerFactory(() => SignUpStepCubit());
  sl.registerFactory(() => SignUpGenderCubit());
  sl.registerFactory(() => SignUpSelectFileCubit());
  sl.registerFactory(() => ForgetPasswordCubit(sl()));
  sl.registerFactory(() => SignUpSpecializationCubit());
  sl.registerFactory(() => ExploreCoursesCubit(repo: sl()));
  sl.registerFactoryParam<VerificationCodeCubit, List<String>, void>((params, _) => VerificationCodeCubit(sl(), email: params[0]));
  sl.registerFactoryParam<NewPasswordCubit, VerificationCodeRequestModel, void>(
    (verificationCodeRequest, _) => NewPasswordCubit(sl(), otp: verificationCodeRequest.otp, email: verificationCodeRequest.email),
  );
}
