import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/shared/models/localized_text_model.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/shared/widgets/normal_text_field_widget.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_university_faculty_specialization_response_body_model.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_policies_cubit/sign_up_policies_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_select_file_cubit/sign_up_select_file_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_universities_faculties_specializations_cubit/sign_up_universities_faculties_specializations_cubit.dart';
import 'package:gradia/features/auth/sign_up/ui/widgets/sign_up_specializations_bottom_sheet_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class SignUpStepTwoWidgets extends StatelessWidget {
  const SignUpStepTwoWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    SignUpCubit cubit = context.read<SignUpCubit>();
    SignUpUniversitiesFacultiesSpecializationsCubit universitiesFacultiesSpecializationsCubit = context.read<SignUpUniversitiesFacultiesSpecializationsCubit>();
    return Center(
      child: Column(
        children: [
          Form(
            key: cubit.stepTwoFormKey,
            child: Column(
              children: [
                BlocBuilder<SignUpUniversitiesFacultiesSpecializationsCubit, SignUpUniversitiesFacultiesSpecializationsState>(
                  builder: (context, state) {
                    return SizedBox(
                      width: 80.percentOf(context.screenWidth),
                      child: Column(
                        children: [
                          // Align(
                          //   alignment: context.isArabic ? Alignment.centerRight : Alignment.centerLeft,
                          //   child: RichText(
                          //     text: TextSpan(
                          //       text: "university".tr(),
                          //       style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                          //       children: [
                          //         TextSpan(
                          //           text: " *",
                          //           style: TextStyle(color: AppColors.primary),
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          // ),
                          // 4.verticalGap,
                          // InkWell(
                          //   child: Container(
                          //     padding: 12.allEdgeInsets,
                          //     decoration: BoxDecoration(
                          //       borderRadius: 4.allBorderRadius,
                          //       border: Border.all(color: context.border),
                          //     ),
                          //     child: Row(
                          //       children: [
                          //         Expanded(
                          //           child: Text("selectUniversity".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                          //         ),
                          //         Icon(Icons.arrow_drop_down, color: context.whiteSecondary),
                          //       ],
                          //     ),
                          //   ),
                          // ),
                          // 16.verticalGap,
                          // cubit.university.id.isEmpty
                          //     ? 0.squareGap
                          //     : Column(
                          //         children: [
                          //           Align(
                          //             alignment: context.isArabic ? Alignment.centerRight : Alignment.centerLeft,
                          //             child: RichText(
                          //               text: TextSpan(
                          //                 text: "faculty".tr(),
                          //                 style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                          //                 children: [
                          //                   TextSpan(
                          //                     text: " *",
                          //                     style: TextStyle(color: AppColors.primary),
                          //                   ),
                          //                 ],
                          //               ),
                          //             ),
                          //           ),
                          //           4.verticalGap,
                          //           Container(
                          //             padding: 12.allEdgeInsets,
                          //             decoration: BoxDecoration(
                          //               borderRadius: 4.allBorderRadius,
                          //               border: Border.all(color: context.border),
                          //             ),
                          //             child: Row(
                          //               children: [
                          //                 Expanded(
                          //                   child: Text("selectFaculty".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                          //                 ),
                          //                 Icon(Icons.arrow_drop_down, color: context.whiteSecondary),
                          //               ],
                          //             ),
                          //           ),
                          //           16.verticalGap,
                          //         ],
                          //       ),
                          // cubit.university.id.isEmpty || cubit.faculty.id.isEmpty
                          //     ? 0.squareGap
                          //     : Column(
                          //         children: [
                          //           Align(
                          //             alignment: context.isArabic ? Alignment.centerRight : Alignment.centerLeft,
                          //             child: RichText(
                          //               text: TextSpan(
                          //                 text: "specialization".tr(),
                          //                 style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                          //                 children: [
                          //                   TextSpan(
                          //                     text: " *",
                          //                     style: TextStyle(color: AppColors.primary),
                          //                   ),
                          //                 ],
                          //               ),
                          //             ),
                          //           ),
                          //           4.verticalGap,
                          //           Container(
                          //             padding: 12.allEdgeInsets,
                          //             decoration: BoxDecoration(
                          //               borderRadius: 4.allBorderRadius,
                          //               border: Border.all(color: context.border),
                          //             ),
                          //             child: Row(
                          //               children: [
                          //                 Expanded(
                          //                   child: Text("selectSpecialization".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                          //                 ),
                          //                 Icon(Icons.arrow_drop_down, color: context.whiteSecondary),
                          //               ],
                          //             ),
                          //           ),
                          //           16.verticalGap,
                          //         ],
                          //       ),
                          Opacity(
                            opacity: state.whenOrNull(success: (_, university, _) => university == null || university.isEmpty ? 0.2 : 1.0) ?? 0.2,
                            child: InkWell(
                              onTap: state.whenOrNull(
                                success: (_, university, _) => university == null || university.isEmpty
                                    ? null
                                    : () async {
                                        bool isArabic = context.isArabic;
                                        SignUpUniversityFacultySpecializationResponseBodyModel? university = await context.showSheet(
                                          builder: (BuildContext context) {
                                            return Container(
                                              width: double.infinity,
                                              padding: 16.allEdgeInsets,
                                              decoration: BoxDecoration(color: context.background, borderRadius: 25.topRadius),
                                              child: Column(
                                                children: [
                                                  Container(
                                                    height: 4,
                                                    width: 10.percentOf(context.screenWidth),
                                                    decoration: BoxDecoration(color: context.border.withAlpha(75), borderRadius: 999.allBorderRadius),
                                                  ),
                                                  20.verticalGap,
                                                  Text("selectUniversity".tr(), style: TextStyles.font18Bold.copyWith(color: context.whiteSecondary)),
                                                  20.verticalGap,
                                                  ListView.separated(
                                                    shrinkWrap: true,
                                                    padding: 0.allEdgeInsets,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: state.maybeWhen(orElse: () => 0, success: (_, universities, _) => universities?.length ?? 0),
                                                    itemBuilder: (_, int index) {
                                                      SignUpUniversityFacultySpecializationResponseBodyModel? university = state.whenOrNull(success: (_, universities, _) => universities?[index]);
                                                      return InkWell(
                                                        onTap: () {
                                                          context.back(result: university);
                                                        },
                                                        child: Container(
                                                          padding: 16.allEdgeInsets,
                                                          decoration: BoxDecoration(
                                                            borderRadius: 12.allBorderRadius,
                                                            border: Border.all(color: context.border),
                                                          ),
                                                          child: Text(
                                                            context.isArabic ? university?.name.ar ?? "" : university?.name.en ?? "",
                                                            style: TextStyles.font16Regular.copyWith(color: context.whiteSecondary),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                    separatorBuilder: (_, _) {
                                                      return 12.verticalGap;
                                                    },
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                        if (university != null) {
                                          cubit.specializations = [];
                                          cubit.university = university;
                                          cubit.facultyController.clear();
                                          cubit.specializationController.clear();
                                          cubit.faculty = SignUpUniversityFacultySpecializationResponseBodyModel(
                                            id: "",
                                            name: LocalizedTextModel(ar: "", en: ""),
                                          );
                                          universitiesFacultiesSpecializationsCubit.getData(university.id);
                                          cubit.universityController.text = isArabic ? (university.name.ar ?? "") : (university.name.en ?? "");
                                          if (cubit.stepTwoIsTaped) cubit.stepTwoFormKey.currentState?.validate();
                                        }
                                      },
                              ),
                              child: NormalTextFieldWidget("university".tr(), enabled: false, hint: "selectUniversity".tr(), controller: cubit.universityController),
                            ),
                          ),
                          16.verticalGap,
                          Opacity(
                            opacity: state.whenOrNull(success: (faculty, _, _) => faculty == null || faculty.isEmpty ? 0.2 : 1.0) ?? 0.2,
                            child: InkWell(
                              onTap: state.whenOrNull(
                                success: (faculty, _, _) => faculty == null || faculty.isEmpty
                                    ? null
                                    : () async {
                                        bool isArabic = context.isArabic;
                                        SignUpUniversityFacultySpecializationResponseBodyModel? faculty = await context.showSheet(
                                          builder: (BuildContext context) {
                                            return Container(
                                              width: double.infinity,
                                              padding: 16.allEdgeInsets,
                                              decoration: BoxDecoration(color: context.background, borderRadius: 25.topRadius),
                                              child: Column(
                                                children: [
                                                  Container(
                                                    height: 4,
                                                    width: 10.percentOf(context.screenWidth),
                                                    decoration: BoxDecoration(color: context.border.withAlpha(75), borderRadius: 999.allBorderRadius),
                                                  ),
                                                  20.verticalGap,
                                                  Text("selectFaculty".tr(), style: TextStyles.font18Bold.copyWith(color: context.whiteSecondary)),
                                                  20.verticalGap,
                                                  ListView.separated(
                                                    shrinkWrap: true,
                                                    padding: 0.allEdgeInsets,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: state.maybeWhen(orElse: () => 0, success: (faculty, _, _) => faculty?.length ?? 0),
                                                    itemBuilder: (_, int index) {
                                                      SignUpUniversityFacultySpecializationResponseBodyModel? faculty = state.whenOrNull(success: (faculty, _, _) => faculty?[index]);
                                                      return InkWell(
                                                        onTap: () {
                                                          context.back(result: faculty);
                                                        },
                                                        child: Container(
                                                          padding: 16.allEdgeInsets,
                                                          decoration: BoxDecoration(
                                                            borderRadius: 12.allBorderRadius,
                                                            border: Border.all(color: context.border),
                                                          ),
                                                          child: Text(
                                                            context.isArabic ? faculty?.name.ar ?? "" : faculty?.name.en ?? "",
                                                            style: TextStyles.font16Regular.copyWith(color: context.whiteSecondary),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                    separatorBuilder: (_, _) {
                                                      return 12.verticalGap;
                                                    },
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                        if (faculty != null) {
                                          cubit.faculty = faculty;
                                          cubit.specializations = [];
                                          cubit.specializationController.clear();
                                          universitiesFacultiesSpecializationsCubit.getData(cubit.university.id, faculty.id);
                                          cubit.facultyController.text = isArabic ? (faculty.name.ar ?? "") : (faculty.name.en ?? "");
                                          if (cubit.stepTwoIsTaped) cubit.stepTwoFormKey.currentState?.validate();
                                        }
                                      },
                              ),
                              child: NormalTextFieldWidget("faculty".tr(), enabled: false, hint: "selectFaculty".tr(), controller: cubit.facultyController),
                            ),
                          ),
                          16.verticalGap,
                          Opacity(
                            opacity: state.whenOrNull(success: (_, _, specialization) => specialization == null || specialization.isEmpty ? 0.2 : 1.0) ?? 0.2,
                            child: InkWell(
                              onTap: state.whenOrNull(
                                success: (_, _, specializations) => specializations == null || specializations.isEmpty
                                    ? null
                                    : () async {
                                        bool isArabic = context.isArabic;
                                        List<SignUpUniversityFacultySpecializationResponseBodyModel>? specializations = await context.showSheet(
                                          builder: (BuildContext context) {
                                            return SignUpSpecializationsBottomSheetWidget(state.whenOrNull(success: (_, _, specializations) => specializations));
                                          },
                                        );
                                        if (specializations != null) {
                                          cubit.specializations = specializations;
                                          cubit.specializationController.text = isArabic
                                              ? specializations.map((specialization) => specialization.name.ar ?? "").toList().join(", ")
                                              : specializations.map((specialization) => specialization.name.en ?? "").toList().join(", ");
                                          if (cubit.stepTwoIsTaped) cubit.stepTwoFormKey.currentState?.validate();
                                        }
                                      },
                              ),
                              child: NormalTextFieldWidget("specialization".tr(), enabled: false, hint: "selectSpecialization".tr(), controller: cubit.specializationController),
                            ),
                          ),
                          // 16.verticalGap,
                          // SizedBox(
                          //   width: 80.percentOf(context.screenWidth),
                          //   child: BlocBuilder<SpecializationCubit, List<String>>(
                          //     builder: (context, specializations) {
                          //       return ListView.separated(
                          //         shrinkWrap: true,
                          //         padding: 0.allEdgeInsets,
                          //         physics: NeverScrollableScrollPhysics(),
                          //         itemCount: specializations.length,
                          //         itemBuilder: (_, index) {
                          //           return NormalTextFieldWidget(
                          //             "${"specialization".tr()} ${index + 1}",
                          //             initValue: specializations[index],
                          //             hint: specializationCubit.specializationHints[Random().nextInt(specializationCubit.specializationHints.length)],
                          //             onChanged: (value) {
                          //               specializations[index] = value?.trim() ?? "";
                          //               cubit.specializations = specializations;
                          //               if (cubit.stepTwoIsTaped) cubit.stepTwoFormKey.currentState?.validate();
                          //             },
                          //             suffixIcon: ((index == specializations.length - 1) && (index != 0))
                          //                 ? InkWell(
                          //                     onTap: () {
                          //                       specializationCubit.removeSpecialization();
                          //                       cubit.specializations = specializations;
                          //                     },
                          //                     child: Icon(Icons.remove_circle, color: context.border),
                          //                   )
                          //                 : null,
                          //           );
                          //         },
                          //         separatorBuilder: (_, __) {
                          //           return 16.verticalGap;
                          //         },
                          //       );
                          //     },
                          //   ),
                          // ),
                          // 4.verticalGap,
                          // SizedBox(
                          //   width: 80.percentOf(context.screenWidth),
                          //   child: Align(
                          //     alignment: context.isArabic ? AlignmentGeometry.centerRight : Alignment.centerLeft,
                          //     child: InkWell(
                          //       onTap: () {
                          //         specializationCubit.addSpecialization();
                          //         cubit.specializations = specializationCubit.state;
                          //       },
                          //       child: Text("addSpecialization".tr(), style: TextStyles.font12Bold.copyWith(decorationThickness: 1.5, color: context.mainOrange)),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    );
                  },
                ),
                16.verticalGap,
                SizedBox(
                  width: 80.percentOf(context.screenWidth),
                  child: Text("civilIdOrPassport".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                ),
                4.verticalGap,
                BlocBuilder<SignUpSelectFileCubit, File?>(
                  builder: (context, file) {
                    SignUpSelectFileCubit selectFileCubit = context.read<SignUpSelectFileCubit>();
                    return InkWell(
                      borderRadius: 8.allBorderRadius,
                      onTap: () => selectFileCubit.selectFile().then((_) => cubit.civilIdPic = file),
                      child: Container(
                        padding: 16.allEdgeInsets,
                        width: 80.percentOf(context.screenWidth),
                        decoration: BoxDecoration(
                          borderRadius: 8.allBorderRadius,
                          border: Border.all(color: context.border),
                        ),
                        alignment: Alignment.center,
                        child: file == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(AppAssets.uploadFile, height: 24, width: 24, colorFilter: ColorFilter.mode(context.whiteSecondary, BlendMode.srcIn)),
                                  2.verticalGap,
                                  Text("pleaseMakeSureToUploadItWithFollowingFormats".tr(), style: TextStyles.font8Medium.copyWith(color: context.whiteSecondary)),
                                  2.verticalGap,
                                  Text(AppStrings.fileFormats, style: TextStyles.font8Light.copyWith(color: context.whiteSecondary)),
                                ],
                              )
                            : Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      file.path.split('/').last,
                                      maxLines: 1,
                                      style: TextStyles.font12Medium.copyWith(color: context.whiteSecondary),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () => selectFileCubit.removeFile().then((_) => cubit.civilIdPic = null),
                                    child: Icon(Icons.remove_circle, color: context.border),
                                  ),
                                ],
                              ),
                      ),
                    );
                  },
                ),
                16.verticalGap,
                SizedBox(
                  width: 80.percentOf(context.screenWidth),
                  child: BlocBuilder<SignUpPoliciesCubit, bool>(
                    builder: (context, isAgreed) {
                      SignUpPoliciesCubit policiesCubit = context.read<SignUpPoliciesCubit>();
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              policiesCubit.changePoliciesState();
                              cubit.policies = policiesCubit.state;
                            },
                            child: AnimatedContainer(
                              width: 15,
                              height: 15,
                              duration: 250.milSec,
                              padding: 4.allEdgeInsets,
                              decoration: BoxDecoration(
                                borderRadius: 4.allBorderRadius,
                                border: Border.all(color: context.border),
                                color: isAgreed ? context.mainOrange : context.transparent,
                              ),
                              child: AnimatedContainer(
                                duration: 250.milSec,
                                decoration: BoxDecoration(color: isAgreed ? context.mainWhite : context.transparent, shape: BoxShape.circle),
                              ),
                            ),
                          ),
                          8.horizontalGap,
                          Flexible(
                            child: RichText(
                              text: TextSpan(
                                text: "agreeTo".tr(),
                                style: TextStyles.font10Regular.copyWith(color: context.whiteSecondary),
                                children: [
                                  WidgetSpan(
                                    child: InkWell(
                                      onTap: () => launchUrl(Uri.parse("https://docs.google.com/document/d/1UfDDoYLquF1_rFmmLWI8lPOzVVxKLfa4hgAVnJmxA1s/edit?usp=sharing")),
                                      child: Text(
                                        "termsAndPolicies".tr(),
                                        style: TextStyles.font10Bold.copyWith(color: context.whiteSecondary, decoration: TextDecoration.underline, decorationColor: context.whiteSecondary),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          12.verticalGap,
          BlocBuilder<SignUpCubit, SignUpState>(
            builder: (context, state) {
              return CustomButton(
                formKey: cubit.stepTwoFormKey,
                onValid: () => cubit.signUp(),
                onClick: () => cubit.stepTwoIsTaped = true,
                title: state.maybeWhen(
                  orElse: () => "signUp".tr().toUpperCase(),
                  loading: () => Padding(
                    padding: 8.allEdgeInsets,
                    child: CircularProgressIndicator(color: context.mainWhite),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
