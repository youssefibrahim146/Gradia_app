import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/dio_consumer.dart';
import 'package:gradia/core/shared/logic/specialization_cubit/specialization_cubit.dart';
import 'package:gradia/features/auth/forget_password/data/repos/forget_password_repo.dart';
import 'package:gradia/features/auth/forget_password/logic/forget_password_cubit/forget_password_cubit.dart';
import 'package:gradia/features/auth/login/data/repos/login_repo.dart';
import 'package:gradia/features/auth/login/logic/login_cubit/login_cubit.dart';
import 'package:gradia/features/auth/new_password/data/repo/new_password_repo.dart';
import 'package:gradia/features/auth/new_password/logic/new_password_cubit/new_password_cubit.dart';
import 'package:gradia/features/auth/sign_up/data/repos/sign_up_repo.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_gender_cubit/sign_up_gender_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_policies_cubit/sign_up_policies_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_select_file_cubit/sign_up_select_file_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_step_cubit/sign_up_step_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_universities_faculties_specializations_cubit/sign_up_universities_faculties_specializations_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_universities_faculties_specializations_values_cubit/sign_up_universities_faculties_specializations_values_cubit.dart';
import 'package:gradia/features/auth/verification_code/data/models/verification_code_request_model.dart';
import 'package:gradia/features/auth/verification_code/data/repos/verification_code_repo.dart';
import 'package:gradia/features/auth/verification_code/logic/verification_code_cubit/verification_code_cubit.dart';
import 'package:gradia/features/auth/verify_account/data/repos/verify_account_repo.dart';
import 'package:gradia/features/auth/verify_account/logic/verify_account_cubit/verify_account_cubit.dart';
import 'package:gradia/features/certificate/data/repo/certificaties_repo.dart';
import 'package:gradia/features/certificate/logic/certificaties_cubit.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course/data/repo/courses_repo.dart';
import 'package:gradia/features/course/logic/courses_cubit/courses_cubit.dart';
import 'package:gradia/features/course_details/data/models/course_recorded_args_model.dart';
import 'package:gradia/features/course_details/data/repo/course_details_repo.dart';
import 'package:gradia/features/course_details/logic/course_details_cubit/course_details_cubit.dart';
import 'package:gradia/features/course_recorded_video/logic/course_recorded_video_cubit/course_recorded_video_cubit.dart';
import 'package:gradia/features/course_recorded_video/logic/course_recorded_video_watermark_cubit/course_recorded_video_watermark_cubit.dart';
import 'package:gradia/features/explore_courses/data/repo/explore_courses_repo.dart';
import 'package:gradia/features/explore_courses/logic/search_for_course_cubit/search_for_course_cubit.dart';
import 'package:gradia/features/explore_courses_details/data/repos/explore_courses_details_repo.dart';
import 'package:gradia/features/explore_courses_details/logic/course_details_update_cubit/course_details_update_cubit.dart';
import 'package:gradia/features/explore_courses_details/logic/course_free_video_cubit/course_free_video_cubit.dart';
import 'package:gradia/features/explore_courses_details/logic/join_course_cubit/join_course_cubit.dart';
import 'package:gradia/features/home/data/repos/home_repo.dart';
import 'package:gradia/features/home/logic/home_banner_cubit/home_banner_cubit.dart';
import 'package:gradia/features/home/logic/home_banners_index_cubit/home_banners_index_cubit.dart';
import 'package:gradia/features/onboarding/logic/onboarding_cubit/onboarding_cubit.dart';
import 'package:gradia/features/profile/data/repos/profile_repo.dart';
import 'package:gradia/features/profile/logic/profile_edit_cubit/profile_edit_cubit.dart';
import 'package:gradia/features/profile/logic/profile_edit_mode_cubit/profile_edit_mode_cubit.dart';
import 'package:gradia/features/profile/logic/profile_update_image_cubit/profile_update_image_cubit.dart';
import 'package:gradia/features/settings/logic/setting_language_cubit/setting_language_cubit.dart';
import 'package:gradia/features/splash/data/repos/splash_repo.dart';
import 'package:gradia/features/splash/logic/splash_cubit/splash_cubit.dart';
import 'package:gradia/features/wish_list/data/repos/wish_list_repo.dart';
import 'package:gradia/features/wish_list/logic/wish_list_cubit/wish_list_cubit.dart';

class DependencyInjection {
  static final GetIt getIt = GetIt.instance;

  static Future<void> init() async {
    getIt.registerLazySingleton<ApiConsumer>(() => DioConsumer(dio: Dio()));

    // repositories
    getIt.registerLazySingleton(() => HomeRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => LoginRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => SignUpRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => SplashRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => ProfileRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => CoursesRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => WishListRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => NewPasswordRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => VerifyAccountRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => ForgetPasswordRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => ExploreCoursesRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => CourseMaterialsRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => VerificationCodeRepo(getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => CertificatiesRepo(api: getIt<ApiConsumer>()));
    getIt.registerLazySingleton(() => ExploreCoursesDetailsRepo(getIt<ApiConsumer>()));

    // cubits
    getIt.registerFactory(() => OnboardingCubit());
    getIt.registerFactory(() => SignUpStepCubit());
    getIt.registerFactory(() => SignUpGenderCubit());
    getIt.registerFactory(() => SpecializationCubit());
    getIt.registerFactory(() => SignUpPoliciesCubit());
    getIt.registerFactory(() => ProfileEditModeCubit());
    getIt.registerFactory(() => SettingLanguageCubit());
    getIt.registerFactory(() => SignUpSelectFileCubit());
    getIt.registerFactory(() => HomeBannersIndexCubit());
    getIt.registerFactory(() => ProfileUpdateImageCubit());
    getIt.registerFactory(() => LoginCubit(getIt<LoginRepo>()));
    getIt.registerFactory(() => SignUpCubit(getIt<SignUpRepo>()));
    getIt.registerFactory(() => SplashCubit(getIt<SplashRepo>()));
    getIt.registerFactory(() => CertificatiesCubit(repo: getIt()));
    getIt.registerFactory(() => CoursesCubit(getIt<CoursesRepo>()));
    getIt.registerFactory(() => HomeBannerCubit(getIt<HomeRepo>()));
    getIt.registerFactory(() => CourseRecordedVideoWatermarkCubit());
    getIt.registerFactory(() => WishListCubit(getIt<WishListRepo>()));
    getIt.registerFactory(() => ProfileEditCubit(getIt<ProfileRepo>()));
    getIt.registerFactory(() => VerifyAccountCubit(getIt<VerifyAccountRepo>()));
    getIt.registerFactory(() => ForgetPasswordCubit(getIt<ForgetPasswordRepo>()));
    getIt.registerFactory(() => SearchForCourseCubit(getIt<ExploreCoursesRepo>()));
    getIt.registerFactory(() => SignUpUniversitiesFacultiesSpecializationsValuesCubit());
    getIt.registerFactory(() => SignUpUniversitiesFacultiesSpecializationsCubit(getIt<SignUpRepo>()));
    getIt.registerFactoryParam<JoinCourseCubit, String, void>((courseId, _) => JoinCourseCubit(getIt<ExploreCoursesDetailsRepo>(), courseId));
    getIt.registerFactoryParam<CourseDetailsUpdateCubit, CourseResponseDataCourseModel, void>((course, _) => CourseDetailsUpdateCubit(course));
    getIt.registerFactoryParam<VerificationCodeCubit, String, void>((email, _) => VerificationCodeCubit(getIt<VerificationCodeRepo>(), email: email));
    getIt.registerFactoryParam<CourseFreeVideoCubit, String, void>((courseId, _) => CourseFreeVideoCubit(getIt<ExploreCoursesDetailsRepo>(), courseId));
    getIt.registerFactoryParam<CourseRecordedVideoCubit, CourseRecordedArgsModel, void>((courseRecordedArgs, _) => CourseRecordedVideoCubit(courseRecordedArgs));
    getIt.registerFactoryParam<CourseDetailsCubit, CourseResponseDataCourseModel, void>((course, _) => CourseDetailsCubit(getIt<CourseMaterialsRepo>(), course));
    getIt.registerFactoryParam<NewPasswordCubit, VerificationCodeRequestModel, void>(
      (verificationCodeRequest, _) => NewPasswordCubit(getIt<NewPasswordRepo>(), otp: verificationCodeRequest.otp, email: verificationCodeRequest.email),
    );
  }
}
