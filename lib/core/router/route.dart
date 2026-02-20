import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/dependency_injection/dependency_injection.dart';
import 'package:gradia/core/shared/logic/specialization_cubit/specialization_cubit.dart';
import 'package:gradia/features/about/ui/about_gradia_screen.dart';
import 'package:gradia/features/assignment/presentation/view/ui/assignment_screen.dart';
import 'package:gradia/features/auth/forget_password/logic/forget_password_cubit/forget_password_cubit.dart';
import 'package:gradia/features/auth/forget_password/ui/forget_password_screen.dart';
import 'package:gradia/features/auth/login/logic/login_cubit/login_cubit.dart';
import 'package:gradia/features/auth/login/ui/login_screen.dart';
import 'package:gradia/features/auth/new_password/logic/new_password_cubit/new_password_cubit.dart';
import 'package:gradia/features/auth/new_password/ui/new_password_screen.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_gender_cubit/sign_up_gender_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_policies_cubit/sign_up_policies_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_select_file_cubit/sign_up_select_file_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_step_cubit/sign_up_step_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_universities_faculties_specializations_cubit/sign_up_universities_faculties_specializations_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_universities_faculties_specializations_values_cubit/sign_up_universities_faculties_specializations_values_cubit.dart';
import 'package:gradia/features/auth/sign_up/ui/sign_up_screen.dart';
import 'package:gradia/features/auth/verification_code/data/models/verification_code_request_model.dart';
import 'package:gradia/features/auth/verification_code/logic/verification_code_cubit/verification_code_cubit.dart';
import 'package:gradia/features/auth/verification_code/ui/verification_code_screen.dart';
import 'package:gradia/features/auth/verify_account/logic/verify_account_cubit/verify_account_cubit.dart';
import 'package:gradia/features/auth/verify_account/ui/verify_account_screen.dart';
import 'package:gradia/features/certificate/data/model/certificaties_model.dart';
import 'package:gradia/features/certificate/logic/certificaties_cubit.dart';
import 'package:gradia/features/certificate/presentation/view/ui/certificate_screen.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course/logic/courses_cubit/courses_cubit.dart';
import 'package:gradia/features/course/ui/course_screen.dart';
import 'package:gradia/features/course_details/data/models/course_recorded_args_model.dart';
import 'package:gradia/features/course_details/logic/course_details_cubit/course_details_cubit.dart';
import 'package:gradia/features/course_details/ui/course_details_screen.dart';
import 'package:gradia/features/course_recorded_video/logic/course_recorded_video_cubit/course_recorded_video_cubit.dart';
import 'package:gradia/features/course_recorded_video/logic/course_recorded_video_watermark_cubit/course_recorded_video_watermark_cubit.dart';
import 'package:gradia/features/course_recorded_video/ui/course_recorded_video_screen.dart';
import 'package:gradia/features/explore_courses/logic/search_for_course_cubit/search_for_course_cubit.dart';
import 'package:gradia/features/explore_courses/ui/explore_courses_screen.dart';
import 'package:gradia/features/explore_courses_details/logic/course_details_update_cubit/course_details_update_cubit.dart';
import 'package:gradia/features/explore_courses_details/logic/course_free_video_cubit/course_free_video_cubit.dart';
import 'package:gradia/features/explore_courses_details/logic/join_course_cubit/join_course_cubit.dart';
import 'package:gradia/features/explore_courses_details/ui/explore_courses_details_screen.dart';
import 'package:gradia/features/home/logic/home_banner_cubit/home_banner_cubit.dart';
import 'package:gradia/features/home/logic/home_banners_index_cubit/home_banners_index_cubit.dart';
import 'package:gradia/features/home/ui/home_screen.dart';
import 'package:gradia/features/onboarding/logic/onboarding_cubit/onboarding_cubit.dart';
import 'package:gradia/features/onboarding/ui/onboarding_screen.dart';
import 'package:gradia/features/payment_method/presentation/view/ui/payment_method_screen.dart';
import 'package:gradia/features/profile/logic/profile_edit_cubit/profile_edit_cubit.dart';
import 'package:gradia/features/profile/logic/profile_edit_mode_cubit/profile_edit_mode_cubit.dart';
import 'package:gradia/features/profile/logic/profile_update_image_cubit/profile_update_image_cubit.dart';
import 'package:gradia/features/profile/ui/profile_screen.dart';
import 'package:gradia/features/settings/logic/setting_language_cubit/setting_language_cubit.dart';
import 'package:gradia/features/settings/ui/settings_screen.dart';
import 'package:gradia/features/splash/logic/splash_cubit/splash_cubit.dart';
import 'package:gradia/features/splash/ui/splash_screen.dart';
import 'package:gradia/features/view_certificate/presentation/view/ui/view_certificate_screen.dart';
import 'package:gradia/features/wish_list/logic/wish_list_cubit/wish_list_cubit.dart';
import 'package:gradia/features/wish_list/ui/wish_list_screen.dart';

import 'routes.dart';

class AppRoutes {
  static NavKitGeneratedRoute navKitFailureRoute = NavKitGeneratedRoute(builder: (_) => Text("dddddd"));
  static List<NavKitGeneratedRoute> navKitRoutes = [
    NavKitGeneratedRoute(name: Routes.about, builder: (_) => AboutGradiaScreen()),
    NavKitGeneratedRoute(name: Routes.assignment, builder: (_) => AssignmentScreen()),
    NavKitGeneratedRoute(name: Routes.paymentMethod, builder: (_) => PaymentMethodScreen()),
    NavKitGeneratedRoute(
      name: Routes.courseRecordedVideoScreen,
      builder: (settings) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => DependencyInjection.getIt<CourseRecordedVideoWatermarkCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<CourseRecordedVideoCubit>(param1: settings.arguments as CourseRecordedArgsModel)),
        ],
        child: CourseRecordedVideoScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.login,
      builder: (_) => BlocProvider(create: (_) => DependencyInjection.getIt<LoginCubit>(), child: LoginScreen()),
    ),
    NavKitGeneratedRoute(
      name: Routes.viewCertificate,
      builder: (settings) => ViewCertificateScreen(certificate: settings.arguments as CertificateModel),
    ),
    NavKitGeneratedRoute(
      name: Routes.splash,
      builder: (_) => BlocProvider(create: (_) => DependencyInjection.getIt<SplashCubit>(), child: SplashScreen()),
    ),
    NavKitGeneratedRoute(
      name: Routes.forgetPassword,
      builder: (_) => BlocProvider(create: (_) => DependencyInjection.getIt<ForgetPasswordCubit>(), child: ForgetPasswordScreen()),
    ),
    NavKitGeneratedRoute(
      name: Routes.onBoarding,
      duration: 2000.milSec,
      builder: (_) => BlocProvider(create: (_) => DependencyInjection.getIt<OnboardingCubit>(), child: OnboardingScreen()),
    ),
    NavKitGeneratedRoute(
      name: Routes.certificate,
      builder: (_) => BlocProvider(create: (_) => DependencyInjection.getIt<CertificatiesCubit>()..getCertificaties(), child: CertificateScreen()),
    ),
    NavKitGeneratedRoute(
      name: Routes.wishList,
      builder: (_) => MultiBlocProvider(
        providers: [BlocProvider(create: (_) => DependencyInjection.getIt<WishListCubit>())],
        child: WishListScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.myCourses,
      builder: (_) => MultiBlocProvider(
        providers: [BlocProvider(create: (_) => DependencyInjection.getIt<CoursesCubit>())],
        child: const CourseScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.settings,
      builder: (_) => MultiBlocProvider(
        providers: [BlocProvider(create: (_) => DependencyInjection.getIt<SettingLanguageCubit>())],
        child: SettingsScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.verifyAccount,
      builder: (_) => MultiBlocProvider(
        providers: [BlocProvider(create: (_) => DependencyInjection.getIt<VerifyAccountCubit>())],
        child: VerifyAccountScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.exploreCourses,
      builder: (_) => MultiBlocProvider(
        providers: [BlocProvider(create: (_) => DependencyInjection.getIt<SearchForCourseCubit>())],
        child: ExploreCoursesScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.newPassword,
      builder: (settings) => BlocProvider(
        create: (_) => DependencyInjection.getIt<NewPasswordCubit>(param1: settings.arguments as VerificationCodeRequestModel),
        child: NewPasswordScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.home,
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => DependencyInjection.getIt<HomeBannerCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<HomeBannersIndexCubit>()),
        ],
        child: HomeScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.verification,
      builder: (settings) => BlocProvider(
        create: (_) => DependencyInjection.getIt<VerificationCodeCubit>(param1: (settings.arguments as List<String>)[0]),
        child: VerificationCodeScreen(nextScreen: (settings.arguments as List<String>)[1]),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.courseMaterials,
      builder: (settings) => MultiBlocProvider(
        providers: [BlocProvider(create: (_) => DependencyInjection.getIt<CourseDetailsCubit>(param1: settings.arguments as CourseResponseDataCourseModel))],
        child: CourseDetailsScreen(course: settings.arguments as CourseResponseDataCourseModel),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.profile,
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => DependencyInjection.getIt<ProfileEditCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<ProfileEditModeCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<ProfileUpdateImageCubit>()),
        ],
        child: ProfileScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.exploreCoursesDetails,
      builder: (settings) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => DependencyInjection.getIt<JoinCourseCubit>(param1: (settings.arguments as CourseResponseDataCourseModel).id)),
          BlocProvider(create: (_) => DependencyInjection.getIt<CourseFreeVideoCubit>(param1: (settings.arguments as CourseResponseDataCourseModel).id)),
          BlocProvider(create: (_) => DependencyInjection.getIt<CourseDetailsUpdateCubit>(param1: settings.arguments as CourseResponseDataCourseModel)),
        ],
        child: ExploreCoursesDetailsScreen(),
      ),
    ),
    NavKitGeneratedRoute(
      name: Routes.signUp,
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => DependencyInjection.getIt<SignUpCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<SignUpStepCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<SignUpGenderCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<SignUpPoliciesCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<SpecializationCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<SignUpSelectFileCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<SignUpUniversitiesFacultiesSpecializationsCubit>()),
          BlocProvider(create: (_) => DependencyInjection.getIt<SignUpUniversitiesFacultiesSpecializationsValuesCubit>()),
        ],
        child: SignUpScreen(),
      ),
    ),
  ];
}
