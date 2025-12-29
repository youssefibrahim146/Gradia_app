// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_navkit/flutter_navkit.dart';
// import 'package:flutter_numkit/flutter_numkit.dart';
// import 'package:gradia/core/Router/routes.dart';
// import 'package:gradia/core/theming/colors.dart';
// import 'package:gradia/core/theming/text_styles.dart';
// import 'package:gradia/core/utils/constants/app_strings.dart';
// import 'package:gradia/core/shared/widgets/bottom_course.dart';
// import 'package:gradia/core/shared/widgets/header_gradia_app.dart';
// import 'package:gradia/features/certificate/data/model/certificaties_model.dart';
// import 'package:gradia/features/certificate/logic/certificaties_cubit.dart';
// import 'package:gradia/features/certificate/logic/certificaties_state.dart';
// import 'package:gradia/features/certificate/presentation/view/widgets/course_card_widget.dart';

// class CertificateScreen extends StatelessWidget {
//   const CertificateScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const HeaderGradiaApp(),
//               18.verticalGap,

//               Center(
//                 child: Text(
//                   AppStrings.completedCourses,
//                   style: TextStyles.font20SemiBold.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: ColorsManager.secondary,
//                   ),
//                 ),
//               ),

//               25.verticalGap,

//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                 child: Container(
//                   width: double.infinity,

//                   height: MediaQuery.of(context).size.height * 0.57,
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: ColorsManager.lightGray15,
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   child: BlocBuilder<CertificatiesCubit, CertificatiesState>(
//                     builder: (context, state) {
//                       return state.when(
//                         initial: () => const SizedBox(),

//                         loading: () =>
//                             const Center(child: CircularProgressIndicator()),

//                         error: (message) => Center(
//                           child: Text(
//                             message,
//                             style: TextStyles.font16Bold.copyWith(
//                               color: ColorsManager.primary,
//                             ),
//                           ),
//                         ),

//                         success: (data) {
//                           return ListView.separated(
//                             itemCount: data.data.length,
//                             separatorBuilder: (_, __) => 12.verticalGap,
//                             itemBuilder: (context, index) {
//                               final CertificateModel certificate =
//                                   data.data[index];

//                               return CourseCardWidget(certificate: certificate);
//                             },
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ),

//               40.verticalGap,
//               SizedBox(
//                 width: double.infinity,
//                 height: 48,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     padding: EdgeInsets.zero,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                   onPressed: () {
//                     context.toNamed(Routes.viewCertificate);
//                   },
//                   child: Ink(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(14),
//                       gradient: const LinearGradient(
//                         colors: [
//                           ColorsManager.secondary,
//                           ColorsManager.primary,
//                         ],
//                       ),
//                     ),
//                     child: Center(
//                       child: Text(
//                         AppStrings.viewCertificate,
//                         style: TextStyles.font18Bold.copyWith(
//                           color: ColorsManager.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),

//               8.verticalGap,

//               const BottomCourse(),

//               20.verticalGap,
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/shared/widgets/bottom_course.dart';
import 'package:gradia/core/shared/widgets/header_gradia_app.dart';
import 'package:gradia/features/certificate/data/model/certificaties_model.dart';
import 'package:gradia/features/certificate/logic/certificaties_cubit.dart';
import 'package:gradia/features/certificate/logic/certificaties_state.dart';
import 'package:gradia/features/certificate/presentation/view/widgets/course_card_widget.dart';

class CertificateScreen extends StatelessWidget {
  const CertificateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderGradiaApp(),
              18.verticalGap,

              Center(
                child: Text(
                  AppStrings.completedCourses,
                  style: TextStyles.font20SemiBold.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.secondary,
                  ),
                ),
              ),

              25.verticalGap,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * 0.57,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ColorsManager.lightGray15,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: BlocBuilder<CertificatiesCubit, CertificatiesState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () => const SizedBox(),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (message) => Center(
                          child: Text(
                            message,
                            style: TextStyles.font16Bold.copyWith(
                              color: ColorsManager.primary,
                            ),
                          ),
                        ),
                        success: (data) {
                          return ListView.separated(
                            itemCount: data.data.length,
                            separatorBuilder: (_, __) => 12.verticalGap,
                            itemBuilder: (context, index) {
                              final CertificateModel certificate =
                                  data.data[index];

                              return GestureDetector(
                                onTap: () {
                                  context.toNamed(
                                    Routes.viewCertificate,
                                    args: certificate,
                                  );
                                },
                                child: CourseCardWidget(
                                  certificate: certificate,
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),

              40.verticalGap,
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    final cubit = context.read<CertificatiesCubit>();
                    final data = cubit.state.maybeWhen(
                      success: (certs) => certs.data,
                      orElse: () => <CertificateModel>[],
                    );
                    if (data.isNotEmpty) {
                      context.toNamed(Routes.viewCertificate, args: data);
                    }
                  },
                  child: Ink(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: const LinearGradient(
                        colors: [
                          ColorsManager.secondary,
                          ColorsManager.primary,
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        AppStrings.viewCertificate,
                        style: TextStyles.font18Bold.copyWith(
                          color: ColorsManager.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              8.verticalGap,
              const BottomCourse(),
              20.verticalGap,
            ],
          ),
        ),
      ),
    );
  }
}
