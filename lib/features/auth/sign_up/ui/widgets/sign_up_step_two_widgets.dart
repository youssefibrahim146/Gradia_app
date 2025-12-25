import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_select_file_cubit/sign_up_select_file_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_specialization_cubit/sign_up_specialization_cubit.dart';
import 'package:gradia/features/auth/sign_up/ui/widgets/sign_up_step_two_field_widget.dart';

class SignUpStepTwoWidgets extends StatelessWidget {
  const SignUpStepTwoWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    SignUpCubit cubit = context.read<SignUpCubit>();
    SignUpSelectFileCubit selectFileCubit = context.read<SignUpSelectFileCubit>();
    SignUpSpecializationCubit specializationCubit = context.read<SignUpSpecializationCubit>();
    return Center(
      child: Column(
        children: [
          Form(
            key: cubit.stepTwoFormKey,
            child: Column(
              children: [
                SignUpStepTwoFieldWidget(
                  AppStrings.university,
                  hint: "Stanford University",
                  initValue: cubit.university,
                  onChanged: (value) {
                    cubit.university = value ?? "";
                    if (cubit.stepTwoIsTaped) cubit.stepTwoFormKey.currentState?.validate();
                  },
                ),
                16.verticalGap,
                SignUpStepTwoFieldWidget(
                  AppStrings.faculty,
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
                            "${AppStrings.specialization} ${index + 1}",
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
                                    child: Icon(Icons.remove_circle, color: ColorsManager.grey),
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
                    alignment: AlignmentGeometry.centerLeft,
                    child: InkWell(
                      onTap: () {
                        specializationCubit.addSpecialization();
                        cubit.specializations = specializationCubit.state;
                      },
                      child: Text("Add Specialization?", style: TextStyles.font12Bold.copyWith(decorationThickness: 1.5, color: ColorsManager.primary)),
                    ),
                  ),
                ),
                16.verticalGap,
                SizedBox(
                  width: 80.percentOf(context.screenWidth),
                  child: Text(AppStrings.civilIdOrPassport, style: TextStyles.font12Regular.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                ),
                4.verticalGap,
                BlocBuilder<SignUpSelectFileCubit, File?>(
                  builder: (context, file) {
                    return InkWell(
                      borderRadius: 8.allBorderRadius,
                      onTap: () => selectFileCubit.selectFile().then((_) => cubit.civilIdPic = file),
                      child: Container(
                        padding: 16.allEdgeInsets,
                        width: 80.percentOf(context.screenWidth),
                        decoration: BoxDecoration(
                          borderRadius: 8.allBorderRadius,
                          border: Border.all(color: ColorsManager.lightGray3),
                        ),
                        alignment: Alignment.center,
                        child: file == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(AppAssets.uploadFile, height: 24, width: 24),
                                  2.verticalGap,
                                  Text(AppStrings.pleaseMakeSureToUploadItWithFollowingFormats, style: TextStyles.font8Medium.copyWith(color: ColorsManager.black)),
                                  2.verticalGap,
                                  Text(AppStrings.fileFormats, style: TextStyles.font8Light.copyWith(color: ColorsManager.black)),
                                ],
                              )
                            : Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      file.path.split('/').last,
                                      maxLines: 1,
                                      style: TextStyles.font12Medium.copyWith(color: ColorsManager.black),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () => selectFileCubit.removeFile().then((_) => cubit.civilIdPic = null),
                                    child: Icon(Icons.remove_circle, color: ColorsManager.grey),
                                  ),
                                ],
                              ),
                      ),
                    );
                  },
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
                  orElse: () => AppStrings.signUpButton,
                  loading: () => Padding(
                    padding: 8.allEdgeInsets,
                    child: CircularProgressIndicator(color: ColorsManager.white),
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
