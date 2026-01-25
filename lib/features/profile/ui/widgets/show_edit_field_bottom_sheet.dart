import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/dependency_injection/dependency_injection.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/shared/widgets/name_field_widget.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/profile/logic/profile_edit_cubit/profile_edit_cubit.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';

class ProfileBottomSheets {
  // static Future<String?> updateUniversityFacultyBottomSheet(
  //   BuildContext context, {
  //   required String type,
  //   required String label,
  //   required ProfileEditCubit cubit,
  //   required UserProfileResponseDataModel? user,
  // }) async {
  //   String returnString = "";
  //   await context.showSheet(
  //     backgroundColor: context.transparent,
  //     builder: (context) {
  //       return BlocProvider(
  //         create: (_) => DependencyInjection.getIt<ProfileEditCubit>(),
  //         child: Container(
  //           width: double.infinity,
  //           padding: 16.onlyEdgeInsets(bottom: MediaQuery.of(context).viewInsets.bottom),
  //           decoration: BoxDecoration(color: context.secondaryWhite.withAlpha(200), borderRadius: 25.topRadius),
  //           child: SingleChildScrollView(
  //             child: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Text(label, style: TextStyles.font16Bold),
  //                 16.verticalGap,
  //                 SizedBox(
  //                   width: 80.percentOf(context.screenWidth),
  //                   child: Form(
  //                     key: cubit.formKey,
  //                     child: Padding(
  //                       padding: 8.allEdgeInsets,
  //                       child: TextFormFieldWidget(
  //                         hintText: label,
  //                         keyboardType: TextInputType.text,
  //                         onChanged: (value) {
  //                           type == "university" ? cubit.setUniversity(value ?? "") : cubit.setFaculty(value ?? "");
  //                           if (cubit.state.isTaped!) cubit.formKey.currentState?.validate();
  //                         },
  //                         validator: (value) => AppValidators.text(value, label: label),
  //                         initValue: type == "university"
  //                             ? (cubit.state.university != null && cubit.state.university!.isNotEmpty ? cubit.state.university! : user?.university ?? "")
  //                             : (cubit.state.faculty != null && cubit.state.faculty!.isNotEmpty ? cubit.state.faculty! : user?.faculty ?? ""),
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 16.verticalGap,
  //                 CustomButton(
  //                   formKey: cubit.formKey,
  //                   title: "save".tr().toUpperCase(),
  //                   onClick: () => cubit.setTaped(true),
  //                   onValid: () {
  //                     cubit.setTaped(false);
  //                     context.back();
  //                     returnString = type == "university" ? cubit.state.university ?? "" : cubit.state.faculty ?? "";
  //                   },
  //                 ),
  //                 16.verticalGap,
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  //   return returnString;
  // }

  static Future<Map<String, String>?> updateNameBottomSheet(BuildContext context, {required ProfileEditCubit cubit, required UserProfileResponseDataModel? user}) async {
    Map<String, String> returnData = {"lastNameEn": "", "lastNameAr": "", "firstNameEn": "", "firstNameAr": ""};
    await context.showSheet(
      backgroundColor: context.transparent,
      builder: (context) {
        return BlocProvider(
          create: (_) => DependencyInjection.getIt<ProfileEditCubit>(),
          child: Container(
            width: double.infinity,
            padding: 16.onlyEdgeInsets(bottom: MediaQuery.of(context).viewInsets.bottom),
            decoration: BoxDecoration(color: context.secondaryWhite.withAlpha(200), borderRadius: 25.topRadius),
            child: Form(
              key: cubit.formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("name".tr(), style: TextStyles.font16Bold),
                    16.verticalGap,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        NameFieldWidget(
                          "${"firstName".tr()} (en)",
                          hint: "John",
                          initValue: cubit.state.firstNameEn != null && cubit.state.firstNameEn!.isNotEmpty ? cubit.state.firstNameEn! : user?.firstname.en ?? "",
                          onChanged: (value) {
                            cubit.setFirstNameEn(value ?? "");
                            cubit.setFirstNameAr(cubit.state.firstNameAr ?? user?.firstname.ar ?? "");
                            if (cubit.state.isTaped!) cubit.formKey.currentState?.validate();
                          },
                        ),
                        8.horizontalGap,
                        NameFieldWidget(
                          "${"lastName".tr()} (en)",
                          hint: "Doe",
                          initValue: cubit.state.lastNameEn != null && cubit.state.lastNameEn!.isNotEmpty ? cubit.state.lastNameEn! : user?.lastname.en ?? "",
                          onChanged: (value) {
                            cubit.setLastNameEn(value ?? "");
                            cubit.setLastNameAr(cubit.state.lastNameAr ?? user?.lastname.ar ?? "");
                            if (cubit.state.isTaped!) cubit.formKey.currentState?.validate();
                          },
                        ),
                      ],
                    ),
                    16.verticalGap,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        NameFieldWidget(
                          "${"lastName".tr()} (ar)",
                          hint: "دو",
                          isArabic: true,
                          initValue: cubit.state.lastNameAr != null && cubit.state.lastNameAr!.isNotEmpty ? cubit.state.lastNameAr! : user?.lastname.ar ?? "",
                          onChanged: (value) {
                            cubit.setLastNameAr(value ?? "");
                            cubit.setLastNameEn(cubit.state.lastNameEn ?? user?.lastname.en ?? "");
                            if (cubit.state.isTaped!) cubit.formKey.currentState?.validate();
                          },
                        ),
                        8.horizontalGap,
                        NameFieldWidget(
                          "${"firstName".tr()} (ar)",
                          hint: "جون",
                          isArabic: true,
                          initValue: cubit.state.firstNameAr != null && cubit.state.firstNameAr!.isNotEmpty ? cubit.state.firstNameAr! : user?.firstname.ar ?? "",
                          onChanged: (value) {
                            cubit.setFirstNameAr(value ?? "");
                            cubit.setFirstNameEn(cubit.state.firstNameEn ?? user?.firstname.en ?? "");
                            if (cubit.state.isTaped!) cubit.formKey.currentState?.validate();
                          },
                        ),
                      ],
                    ),
                    16.verticalGap,
                    CustomButton(
                      formKey: cubit.formKey,
                      title: "save".tr().toUpperCase(),
                      onClick: () => cubit.setTaped(true),
                      onValid: () {
                        cubit.setTaped(false);
                        context.back();
                        returnData = {
                          "lastNameEn": cubit.state.lastNameEn ?? "",
                          "lastNameAr": cubit.state.lastNameAr ?? "",
                          "firstNameEn": cubit.state.firstNameEn ?? "",
                          "firstNameAr": cubit.state.firstNameAr ?? "",
                        };
                      },
                    ),
                    16.verticalGap,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
    return returnData;
  }

  // static Future<List<String>?> updateSpecializationsBottomSheet(
  //   BuildContext context, {
  //   required ProfileEditCubit cubit,
  //   required List<String> specializations,
  //   required UserProfileResponseDataModel? user,
  // }) async {
  //   List<String> returnData = [];
  //   final specializationCubit = DependencyInjection.getIt<SpecializationCubit>();
  //   specializationCubit.clearAndAddAll(specializations);
  //
  //   await context.showSheet(
  //     backgroundColor: context.transparent,
  //     builder: (context) {
  //       return MultiBlocProvider(
  //         providers: [
  //           BlocProvider.value(value: cubit),
  //           BlocProvider.value(value: specializationCubit),
  //         ],
  //         child: Container(
  //           width: double.infinity,
  //           padding: 16.onlyEdgeInsets(bottom: MediaQuery.of(context).viewInsets.bottom),
  //           decoration: BoxDecoration(color: context.secondaryWhite.withAlpha(200), borderRadius: 25.topRadius),
  //           child: Form(
  //             key: cubit.formKey,
  //             child: SingleChildScrollView(
  //               child: Column(
  //                 mainAxisSize: MainAxisSize.min,
  //                 children: [
  //                   Text("specialization".tr(), style: TextStyles.font16Bold),
  //                   16.verticalGap,
  //                   SizedBox(
  //                     width: 80.percentOf(context.screenWidth),
  //                     child: BlocBuilder<SpecializationCubit, List<String>>(
  //                       builder: (context, state) {
  //                         return ListView.separated(
  //                           shrinkWrap: true,
  //                           physics: const NeverScrollableScrollPhysics(),
  //                           itemCount: state.length,
  //                           itemBuilder: (_, index) {
  //                             return NormalTextFieldWidget(
  //                               "${"specialization".tr()} ${index + 1}",
  //                               initValue: state[index],
  //                               hint: specializationCubit.specializationHints[Random().nextInt(specializationCubit.specializationHints.length)],
  //                               onChanged: (value) {
  //                                 state[index] = value?.trim() ?? "";
  //                                 cubit.setSpecializations(state);
  //                                 if (cubit.state.isTaped == true) {
  //                                   cubit.formKey.currentState?.validate();
  //                                 }
  //                               },
  //                               suffixIcon: ((index == state.length - 1) && (index != 0))
  //                                   ? InkWell(
  //                                       onTap: () {
  //                                         specializationCubit.removeSpecialization();
  //                                         cubit.setSpecializations(specializationCubit.state);
  //                                       },
  //                                       child: Icon(Icons.remove_circle, color: context.border),
  //                                     )
  //                                   : null,
  //                             );
  //                           },
  //                           separatorBuilder: (_, __) => 16.verticalGap,
  //                         );
  //                       },
  //                     ),
  //                   ),
  //                   4.verticalGap,
  //                   SizedBox(
  //                     width: 80.percentOf(context.screenWidth),
  //                     child: Align(
  //                       alignment: context.isArabic ? Alignment.centerRight : Alignment.centerLeft,
  //                       child: InkWell(
  //                         onTap: () {
  //                           specializationCubit.addSpecialization();
  //                           cubit.setSpecializations(specializationCubit.state);
  //                         },
  //                         child: Text("addSpecialization".tr(), style: TextStyles.font12Bold.copyWith(decorationThickness: 1.5, color: context.mainOrange)),
  //                       ),
  //                     ),
  //                   ),
  //                   16.verticalGap,
  //                   CustomButton(
  //                     formKey: cubit.formKey,
  //                     title: "save".tr().toUpperCase(),
  //                     onClick: () => cubit.setTaped(true),
  //                     onValid: () {
  //                       cubit.setTaped(false);
  //                       returnData = specializationCubit.state;
  //                       context.back();
  //                     },
  //                   ),
  //
  //                   16.verticalGap,
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  //   return returnData;
  // }
}
