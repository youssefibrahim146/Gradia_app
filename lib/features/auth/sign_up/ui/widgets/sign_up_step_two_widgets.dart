import 'dart:io';
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_policies_cubit/sign_up_policies_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_select_file_cubit/sign_up_select_file_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_specialization_cubit/sign_up_specialization_cubit.dart';
import 'package:gradia/features/auth/sign_up/ui/widgets/sign_up_step_two_field_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class SignUpStepTwoWidgets extends StatelessWidget {
  const SignUpStepTwoWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    SignUpCubit cubit = context.read<SignUpCubit>();
    SignUpSpecializationCubit specializationCubit = context.read<SignUpSpecializationCubit>();
    return Center(
      child: Column(
        children: [
          Form(
            key: cubit.stepTwoFormKey,
            child: Column(
              children: [
                SignUpStepTwoFieldWidget(
                  "university".tr(),
                  hint: "Stanford University",
                  initValue: cubit.university,
                  onChanged: (value) {
                    cubit.university = value ?? "";
                    if (cubit.stepTwoIsTaped) cubit.stepTwoFormKey.currentState?.validate();
                  },
                ),
                16.verticalGap,
                SignUpStepTwoFieldWidget(
                  "faculty".tr(),
                  hint: "School of Engineering",
                  initValue: cubit.faculty,
                  onChanged: (value) {
                    cubit.faculty = value ?? "";
                    if (cubit.stepTwoIsTaped) cubit.stepTwoFormKey.currentState?.validate();
                  },
                ),
                16.verticalGap,
                SizedBox(
                  width: 80.percentOf(context.screenWidth),
                  child: BlocBuilder<SignUpSpecializationCubit, List<String>>(
                    builder: (context, specializations) {
                      return ListView.separated(
                        shrinkWrap: true,
                        padding: 0.allEdgeInsets,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: specializations.length,
                        itemBuilder: (_, index) {
                          return SignUpStepTwoFieldWidget(
                            "${"specialization".tr()} ${index + 1}",
                            initValue: specializations[index],
                            hint: specializationCubit.specializationHints[Random().nextInt(specializationCubit.specializationHints.length)],
                            onChanged: (value) {
                              specializations[index] = value ?? "";
                              cubit.specializations = specializations;
                              if (cubit.stepTwoIsTaped) cubit.stepTwoFormKey.currentState?.validate();
                            },
                            suffixIcon: ((index == specializations.length - 1) && (index != 0))
                                ? InkWell(
                                    onTap: () {
                                      specializationCubit.removeSpecialization();
                                      cubit.specializations = specializations;
                                    },
                                    child: Icon(Icons.remove_circle, color: context.border),
                                  )
                                : null,
                          );
                        },
                        separatorBuilder: (_, __) {
                          return 16.verticalGap;
                        },
                      );
                    },
                  ),
                ),
                4.verticalGap,
                SizedBox(
                  width: 80.percentOf(context.screenWidth),
                  child: Align(
                    alignment: context.locale.languageCode == "ar" ? AlignmentGeometry.centerRight : Alignment.centerLeft,
                    child: InkWell(
                      onTap: () {
                        specializationCubit.addSpecialization();
                        cubit.specializations = specializationCubit.state;
                      },
                      child: Text("addSpecialization".tr(), style: TextStyles.font12Bold.copyWith(decorationThickness: 1.5, color: context.mainOrange)),
                    ),
                  ),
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
