import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import 'package:gradia/features/course_details/logic/course_details_cubit/course_details_cubit.dart';
import 'package:gradia/features/course_details/ui/course_details_screen.dart';
import 'package:gradia/features/course_recorded_vedio/ui/course_recorded_vedio_screen.dart';
import 'package:gradia/features/empty_recorded_or_material_page/presentation/view/ui/empty_recorded_or_material_page_screen.dart';
import 'package:gradia/features/error_show_courses/presentation/view/ui/error_show_courses_screen.dart';
import 'package:gradia/features/explore_courses/logic/search_for_course_cubit/search_for_course_cubit.dart';
import 'package:gradia/features/explore_courses/ui/explore_courses_screen.dart';
import 'package:gradia/features/explore_courses_details/logic/course_details_update_cubit/course_details_update_cubit.dart';
import 'package:gradia/features/explore_courses_details/logic/course_free_video_cubit/course_free_video_cubit.dart';
import 'package:gradia/features/explore_courses_details/ui/explore_courses_details_screen.dart';
import 'package:gradia/features/home/logic/home_banner_cubit/home_banner_cubit.dart';
import 'package:gradia/features/home/logic/home_banners_index_cubit/home_banners_index_cubit.dart';
import 'package:gradia/features/home/ui/home_screen.dart';
import 'package:gradia/features/onboarding/logic/onboarding_cubit/onboarding_cubit.dart';
import 'package:gradia/features/onboarding/ui/onboarding_screen.dart';
import 'package:gradia/features/package_selection/presentation/view/ui/package_selction_screen.dart';
import 'package:gradia/features/package_selection/presentation/view_model/cubit/packege_selection_cubit.dart';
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
import 'package:gradia/features/whish_list/presentation/view/ui/whish_list_screen.dart';

import 'base_routes.dart';
import 'routes.dart';

class AppRoutes {
  static Route<void> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return BaseRoute(
          page: BlocProvider(create: (context) => DependencyInjection.getIt<SplashCubit>(), child: SplashScreen()),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.onBoarding:
        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (_, __, ___) => BlocProvider(create: (context) => DependencyInjection.getIt<OnboardingCubit>(), child: OnboardingScreen()),
          transitionsBuilder: (_, animation, ___, child) {
            CurvedAnimation curved = CurvedAnimation(parent: animation, curve: Curves.easeInOut);
            return FadeTransition(opacity: curved, child: child);
          },
          transitionDuration: 2000.milSec,
        );
      case Routes.login:
        return BaseRoute(
          page: BlocProvider(create: (context) => DependencyInjection.getIt<LoginCubit>(), child: LoginScreen()),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.forgetPassword:
        return BaseRoute(
          page: BlocProvider(create: (context) => DependencyInjection.getIt<ForgetPasswordCubit>(), child: ForgetPasswordScreen()),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.newPassword:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => DependencyInjection.getIt<NewPasswordCubit>(param1: settings.arguments as VerificationCodeRequestModel),
            child: NewPasswordScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.verification:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => DependencyInjection.getIt<VerificationCodeCubit>(param1: (settings.arguments as List<String>)[0]),
            child: VerificationCodeScreen(nextScreen: (settings.arguments as List<String>)[1]),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.signUp:
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => DependencyInjection.getIt<SignUpCubit>()),
              BlocProvider(create: (context) => DependencyInjection.getIt<SignUpStepCubit>()),
              BlocProvider(create: (context) => DependencyInjection.getIt<SignUpGenderCubit>()),
              BlocProvider(create: (context) => DependencyInjection.getIt<SignUpPoliciesCubit>()),
              BlocProvider(create: (context) => DependencyInjection.getIt<SpecializationCubit>()),
              BlocProvider(create: (context) => DependencyInjection.getIt<SignUpSelectFileCubit>()),
            ],
            child: SignUpScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.home:
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => DependencyInjection.getIt<HomeBannerCubit>()),
              BlocProvider(create: (context) => DependencyInjection.getIt<HomeBannersIndexCubit>()),
            ],
            child: HomeScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.errorShowCoursesScreen:
        return BaseRoute(page: const ErrorShowCoursesScreen(), transitionType: RouteTransitionType.fade);
      case Routes.myCourses:
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [BlocProvider(create: (context) => DependencyInjection.getIt<CoursesCubit>())],
            child: const CourseScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.emptyRecordedOrMaterialPageScreen:
        return BaseRoute(page: const EmptyRecordedOrMaterialPageScreen(), transitionType: RouteTransitionType.fade);
      case Routes.assignment:
        return BaseRoute(page: const AssignmentScreen(), transitionType: RouteTransitionType.fade);
      case Routes.courseMaterials:
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [BlocProvider(create: (context) => DependencyInjection.getIt<CourseDetailsCubit>(param1: settings.arguments as CourseResponseDataCourseModel))],
            child: CourseDetailsScreen(course: settings.arguments as CourseResponseDataCourseModel),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.settings:
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [BlocProvider(create: (context) => DependencyInjection.getIt<SettingLanguageCubit>())],
            child: SettingsScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.verifyAccount:
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [BlocProvider(create: (context) => DependencyInjection.getIt<VerifyAccountCubit>())],
            child: VerifyAccountScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.profile:
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => DependencyInjection.getIt<ProfileEditCubit>()),
              BlocProvider(create: (context) => DependencyInjection.getIt<ProfileEditModeCubit>()),
              BlocProvider(create: (context) => DependencyInjection.getIt<ProfileUpdateImageCubit>()),
            ],
            child: ProfileScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.courseRecordedVideoScreen:
        return BaseRoute(page: CourseRecordedVedioScreen(), transitionType: RouteTransitionType.fade);
      case Routes.certificate:
        return BaseRoute(
          page: BlocProvider(create: (context) => DependencyInjection.getIt<CertificatiesCubit>()..getCertificaties(), child: CertificateScreen()),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.viewCertificate:
        final certificate = settings.arguments as CertificateModel;
        return BaseRoute(
          page: ViewCertificateScreen(certificate: certificate),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.exploreCourses:
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [BlocProvider(create: (context) => DependencyInjection.getIt<SearchForCourseCubit>())],
            child: ExploreCoursesScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.exploreCoursesDetails:
        CourseResponseDataCourseModel course = settings.arguments as CourseResponseDataCourseModel;
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => DependencyInjection.getIt<CourseFreeVideoCubit>(param1: course.id)),
              BlocProvider(create: (context) => DependencyInjection.getIt<CourseDetailsUpdateCubit>(param1: course)),
            ],
            child: ExploreCoursesDetailsScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case Routes.about:
        return BaseRoute(page: AboutGradiaScreen(), transitionType: RouteTransitionType.fade);
      case Routes.wishList:
        return BaseRoute(page: WhishListScreen(), transitionType: RouteTransitionType.fade);
      case Routes.paymentMethod:
        return BaseRoute(page: PaymentMethodScreen(), transitionType: RouteTransitionType.fade);
      case Routes.packageSelection:
        return BaseRoute(
          page: BlocProvider(create: (context) => PackegeSelectionCubit(), child: PackageSelctionScreen()),
          transitionType: RouteTransitionType.fade,
        );

      default:
        return _errorPage("Page not found!");
    }
  }

  static BaseRoute _errorPage(String message) {
    return BaseRoute(
      page: Scaffold(body: Center(child: Text(message))),
      transitionType: RouteTransitionType.fade,
    );
  }
}
