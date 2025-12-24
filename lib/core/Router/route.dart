import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/get_it/injection_sl.dart';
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
import 'package:gradia/features/auth/sign_up/logic/sign_up_select_file_cubit/sign_up_select_file_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_specialization_cubit/sign_up_specialization_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_step_cubit/sign_up_step_cubit.dart';
import 'package:gradia/features/auth/sign_up/ui/sign_up_screen.dart';
import 'package:gradia/features/auth/verification_code/data/models/verification_code_request_model.dart';
import 'package:gradia/features/auth/verification_code/logic/verification_code_cubit/verification_code_cubit.dart';
import 'package:gradia/features/auth/verification_code/ui/verification_code_screen.dart';
import 'package:gradia/features/certificate/presentation/view/ui/certificate_screen.dart';
import 'package:gradia/features/course/presentation/view/ui/course_screen.dart';
import 'package:gradia/features/course_materials/presentation/view/ui/course_materials_screen.dart';
import 'package:gradia/features/course_recorded_vedio/presentation/view/ui/course_recorded_vedio_screen.dart';
import 'package:gradia/features/edit_profile/presentation/view/ui/edit_profile_screen.dart';
import 'package:gradia/features/empty_recorded_or_material_page/presentation/view/ui/empty_recorded_or_material_page_screen.dart';
import 'package:gradia/features/error_show_courses/presentation/view/ui/error_show_courses_screen.dart';
import 'package:gradia/features/explore_courses/data/model/explore_courses_model.dart';
import 'package:gradia/features/explore_courses/presentation/view/ui/explore_courses_screen.dart';
import 'package:gradia/features/explore_courses/presentation/view_model/explore_course_cubit.dart';
import 'package:gradia/features/explore_courses_details/presentation/view/ui/explore_courses_details_screen.dart';
import 'package:gradia/features/home/presentation/view/ui/home_screen.dart';
import 'package:gradia/features/home/presentation/view_model/banner_state.dart';
import 'package:gradia/features/onboarding/logic/onboarding_cubit/onboarding_cubit.dart';
import 'package:gradia/features/onboarding/ui/onboarding_screen.dart';
import 'package:gradia/features/package_selection/presentation/view/ui/package_selction_screen.dart';
import 'package:gradia/features/package_selection/presentation/view_model/cubit/packege_selection_cubit.dart';
import 'package:gradia/features/payment_method/presentation/view/ui/payment_method_screen.dart';
import 'package:gradia/features/profile/presentation/view/ui/profile_screen.dart';
import 'package:gradia/features/settings/presentation/view/ui/settings_screen.dart';
import 'package:gradia/features/splash/logic/splash_cubit/splash_cubit.dart';
import 'package:gradia/features/splash/ui/splash_screen.dart';
import 'package:gradia/features/view_certificate/presentation/view/ui/view_certificate_screen.dart';
import 'package:gradia/features/whish_list/presentation/view/ui/whish_list_screen.dart';

import 'base_routes.dart';
import 'route_string.dart';

class AppRoutes {
  static Route<void> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case StringRoute.splash:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => SplashCubit(),
            child: SplashScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.onBoarding:
        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (_, __, ___) => BlocProvider(
            create: (context) => OnboardingCubit(),
            child: OnboardingScreen(),
          ),
          transitionsBuilder: (_, animation, ___, child) {
            CurvedAnimation curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            );
            return FadeTransition(opacity: curved, child: child);
          },
          transitionDuration: 2000.milSec,
        );
      case StringRoute.login:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => sl<LoginCubit>(),
            child: LoginScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.forgetPassword:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => sl<ForgetPasswordCubit>(),
            child: ForgetPasswordScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.newPassword:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => sl<NewPasswordCubit>(
              param1: settings.arguments as VerificationCodeRequestModel,
            ),
            child: NewPasswordScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.verification:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => sl<VerificationCodeCubit>(
              param1: settings.arguments as List<String>,
            ),
            child: VerificationCodeScreen(
              nextScreen: (settings.arguments as List<String>)[1],
            ),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.signUp:
        return BaseRoute(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => sl<SignUpCubit>()),
              BlocProvider(create: (context) => sl<SignUpStepCubit>()),
              BlocProvider(create: (context) => sl<SignUpGenderCubit>()),
              BlocProvider(create: (context) => sl<SignUpSelectFileCubit>()),
              BlocProvider(
                create: (context) => sl<SignUpSpecializationCubit>(),
              ),
            ],
            child: SignUpScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );

      case StringRoute.home:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => BannerCubit(),
            child: const HomeScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.errorShowCoursesScreen:
        return BaseRoute(
          page: const ErrorShowCoursesScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.course:
        return BaseRoute(
          page: const CourseScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.emptyRecordedOrMaterialPageScreen:
        return BaseRoute(
          page: const EmptyRecordedOrMaterialPageScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.assignment:
        return BaseRoute(
          page: const AssignmentScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.courseMaterials:
        return BaseRoute(
          page: CourseMaterialsScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.settings:
        return BaseRoute(
          page: SettingsScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.profile:
        return BaseRoute(
          page: ProfileScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.profileEdit:
        return BaseRoute(
          page: EditProfileScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.courseRecordedVideoScreen:
        return BaseRoute(
          page: CourseRecordedVedioScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.certificate:
        return BaseRoute(
          page: CertificateScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.viewCertificate:
        return BaseRoute(
          page: ViewCertificateScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.exploreCourses:
        return BaseRoute(
          page: BlocProvider(
            create: (BuildContext context) {
              return ExploreCoursesCubit(repo: sl())..getCourses();
            },
            child: ExploreCoursesScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.exploreCoursesDetails:
        final course = settings.arguments as CourseModel;

        return BaseRoute(
          page: ExploreCoursesDetailsScreen(course: course),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.about:
        return BaseRoute(
          page: AboutGradiaScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.wishList:
        return BaseRoute(
          page: WhishListScreen(),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.paymentMethod:
        return BaseRoute(
          page: PaymentMethodScreen(),
          transitionType: RouteTransitionType.fade,
        );
      //   return BaseRoute(
      //     page: CourseVedioScreen(),
      //     transitionType: RouteTransitionType.fade,
      //   ); // case StringRoute.courseVedioScreen:

      case StringRoute.packageSelection:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => PackegeSelectionCubit(),
            child: PackageSelctionScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      // case StringRoute.signUpProfile:
      //   final SignUpRequestModel? signupData = settings.arguments as SignUpRequestModel?;
      //
      //   if (signupData != null) {
      //     return BaseRoute(
      //       page: MultiBlocProvider(
      //         providers: [
      //           BlocProvider(create: (_) => StepCubit()),
      //           BlocProvider.value(value: sl<SignUpCubit>()),
      //         ],
      //         child: SignUpProfileScreen(signupData: signupData),
      //       ),
      //       transitionType: RouteTransitionType.fade,
      //     );
      //   } else {
      //     return BaseRoute(
      //       page: const Scaffold(body: Center(child: Text("Signup data is missing"))),
      //       transitionType: RouteTransitionType.fade,
      //     );
      //   }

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
