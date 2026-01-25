import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/shared/logic/user_cubit/user_cubit.dart';
import 'package:gradia/core/shared/widgets/cached_network_image_widget.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';
import 'package:gradia/features/profile/logic/profile_edit_cubit/profile_edit_cubit.dart';
import 'package:gradia/features/profile/logic/profile_edit_mode_cubit/profile_edit_mode_cubit.dart';
import 'package:gradia/features/profile/logic/profile_update_image_cubit/profile_update_image_cubit.dart';
import 'package:gradia/features/profile/ui/widgets/profile_top_card_widget.dart';
import 'package:gradia/features/profile/ui/widgets/show_edit_field_bottom_sheet.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ProfileEditCubit cubit = context.read<ProfileEditCubit>();
    ProfileEditModeCubit editModeCubit = context.read<ProfileEditModeCubit>();
    ProfileUpdateImageCubit updateImageCubit = context.read<ProfileUpdateImageCubit>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultAppBar(),
              25.verticalGap,
              BlocBuilder<UserCubit, UserProfileResponseDataModel?>(
                builder: (context, user) {
                  return Stack(
                    children: [
                      Column(
                        children: [
                          (80.percentOf(25)).percentOf(context.screenWidth).verticalGap,
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.only(top: (35.percentOf(25)).percentOf(context.screenWidth) + 16, left: 16, right: 16, bottom: 16),
                            decoration: BoxDecoration(
                              borderRadius: 0.onlyBorderRadius(bottomLeft: 25, bottomRight: 25, topLeft: context.isArabic ? 0 : 25, topRight: context.isArabic ? 25 : 0),
                              border: Border.all(color: context.mainOrange),
                              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, stops: [0.2, 1], colors: [context.mainOrange, context.mainDark]),
                            ),
                            child: BlocBuilder<ProfileEditModeCubit, bool>(
                              builder: (context, isEditMode) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    25.verticalGap,
                                    Text("university".tr(), style: TextStyles.font12Bold.copyWith(color: context.mainWhite)),
                                    8.verticalGap,
                                    Center(
                                      child: Text(
                                        context.isArabic ? (user?.university.name.ar ?? "") : (user?.university.name.en ?? ""),
                                        textAlign: TextAlign.center,
                                        style: TextStyles.font14Bold.copyWith(color: context.mainWhite),
                                      ),
                                    ),

                                    // InkWell(
                                    //   onTap: (isEditMode)
                                    //       ? () async => cubit.setUniversity(
                                    //           await ProfileBottomSheets.updateUniversityFacultyBottomSheet(context, user: user, cubit: cubit, type: "university", label: "university".tr()) ?? "",
                                    //         )
                                    //       : null,
                                    //   child: Row(
                                    //     children: [
                                    //       if (isEditMode) 4.horizontalGap,
                                    //       if (isEditMode) Icon(Icons.edit, size: 12, color: context.whiteSecondary),
                                    //       if (isEditMode) 4.horizontalGap,
                                    //       Text("university".tr(), style: TextStyles.font12Bold.copyWith(color: context.mainWhite)),
                                    //     ],
                                    //   ),
                                    // ),
                                    // 8.verticalGap,
                                    // BlocBuilder<ProfileEditCubit, ProfileEditState>(
                                    //   builder: (context, state) {
                                    //     return Center(
                                    //       child: Text(
                                    //         cubit.state.university != null && cubit.state.university!.isNotEmpty ? cubit.state.university! : user?.university ?? "",
                                    //         style: TextStyles.font14Bold.copyWith(color: context.mainWhite),
                                    //       ),
                                    //     );
                                    //   },
                                    // ),
                                    40.verticalGap,
                                    Text("faculty".tr(), style: TextStyles.font12Bold.copyWith(color: context.mainWhite)),
                                    8.verticalGap,
                                    Center(
                                      child: Text(
                                        context.isArabic ? (user?.faculty.name.ar ?? "") : (user?.faculty.name.en ?? ""),
                                        textAlign: TextAlign.center,
                                        style: TextStyles.font14Bold.copyWith(color: context.mainWhite),
                                      ),
                                    ),

                                    // InkWell(
                                    //   onTap: (isEditMode)
                                    //       ? () async => cubit.setFaculty(
                                    //           await ProfileBottomSheets.updateUniversityFacultyBottomSheet(context, user: user, cubit: cubit, type: "faculty", label: "faculty".tr()) ?? "",
                                    //         )
                                    //       : null,
                                    //   child: Row(
                                    //     children: [
                                    //       if (isEditMode) 4.horizontalGap,
                                    //       if (isEditMode) Icon(Icons.edit, size: 12, color: context.whiteSecondary),
                                    //       if (isEditMode) 4.horizontalGap,
                                    //       Text("faculty".tr(), style: TextStyles.font12Bold.copyWith(color: context.mainWhite)),
                                    //     ],
                                    //   ),
                                    // ),
                                    // 8.verticalGap,
                                    // BlocBuilder<ProfileEditCubit, ProfileEditState>(
                                    //   builder: (context, state) {
                                    //     return Center(
                                    //       child: Text(
                                    //         cubit.state.faculty != null && cubit.state.faculty!.isNotEmpty ? cubit.state.faculty! : user?.faculty ?? "",
                                    //         style: TextStyles.font14Bold.copyWith(color: context.mainWhite),
                                    //       ),
                                    //     );
                                    //   },
                                    // ),
                                    40.verticalGap,
                                    Text("specializations".tr(), style: TextStyles.font12Bold.copyWith(color: context.mainWhite)),
                                    8.verticalGap,
                                    Center(
                                      child: Text(
                                        cubit.state.specializations != null && cubit.state.specializations!.isNotEmpty
                                            ? cubit.state.specializations!.map((specialization) => specialization).toList().join(" - ")
                                            : user!.specializations.map((specialization) => context.isArabic ? specialization.name.ar : specialization.name.en).toList().join(" - "),
                                        textAlign: TextAlign.center,
                                        style: TextStyles.font14Bold.copyWith(color: context.mainWhite),
                                      ),
                                    ),
                                    // InkWell(
                                    //   onTap: (isEditMode)
                                    //       ? () async => cubit.setSpecializations(
                                    //           await ProfileBottomSheets.updateSpecializationsBottomSheet(
                                    //                 context,
                                    //                 user: user,
                                    //                 cubit: cubit,
                                    //                 specializations: cubit.state.specializations != null && cubit.state.specializations!.isNotEmpty
                                    //                     ? cubit.state.specializations!
                                    //                     : user?.specializations ?? [],
                                    //               ) ??
                                    //               [],
                                    //         )
                                    //       : null,
                                    //   child: Row(
                                    //     children: [
                                    //       if (isEditMode) 4.horizontalGap,
                                    //       if (isEditMode) Icon(Icons.edit, size: 12, color: context.whiteSecondary),
                                    //       if (isEditMode) 4.horizontalGap,
                                    //       Text("specializations".tr(), style: TextStyles.font12Bold.copyWith(color: context.mainWhite)),
                                    //     ],
                                    //   ),
                                    // ),
                                    // 8.verticalGap,
                                    // BlocBuilder<ProfileEditCubit, ProfileEditState>(
                                    //   builder: (context, state) {
                                    //     UserProfileResponseDataModel user = HiveHelper.user!;
                                    //     return Center(
                                    //       child: Text(
                                    //         cubit.state.specializations != null && cubit.state.specializations!.isNotEmpty
                                    //             ? cubit.state.specializations!.map((specialization) => specialization).toList().join(" - ")
                                    //             : user.specializations.map((specialization) => specialization).toList().join(" - "),
                                    //         style: TextStyles.font14Bold.copyWith(color: context.mainWhite),
                                    //       ),
                                    //     );
                                    //   },
                                    // ),
                                    40.verticalGap,
                                    Text("personalInformation".tr(), style: TextStyles.font16Bold.copyWith(color: context.mainWhite)),
                                    16.verticalGap,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              SvgPicture.asset(AppAssets.phone, colorFilter: ColorFilter.mode(context.mainOrange, BlendMode.srcIn)),
                                              4.horizontalGap,
                                              Expanded(
                                                child: RichText(
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  text: TextSpan(
                                                    text: "${"phoneNumber".tr()}: ",
                                                    style: TextStyles.font10Bold,
                                                    children: [TextSpan(text: user?.phone ?? "", style: TextStyles.font10Regular.copyWith())],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 16, child: VerticalDivider(width: 20)),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              SvgPicture.asset(AppAssets.gmail, colorFilter: ColorFilter.mode(context.mainOrange, BlendMode.srcIn)),
                                              4.horizontalGap,
                                              Expanded(
                                                child: RichText(
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  text: TextSpan(
                                                    text: "${"email".tr()}: ",
                                                    style: TextStyles.font10Bold,
                                                    children: [TextSpan(text: user?.email ?? "", style: TextStyles.font10Regular.copyWith())],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          SizedBox(
                            child: BlocBuilder<ProfileEditModeCubit, bool>(
                              builder: (context, isEditMode) {
                                return Row(
                                  children: [
                                    25.percentOf(context.screenWidth).horizontalGap,
                                    Expanded(
                                      child: InkWell(
                                        onTap: (isEditMode)
                                            ? () async {
                                                Map<String, String> result = await ProfileBottomSheets.updateNameBottomSheet(context, user: user, cubit: cubit) ?? {};
                                                cubit.setLastNameEn(result["lastNameEn"]!);
                                                cubit.setLastNameAr(result["lastNameAr"]!);
                                                cubit.setFirstNameEn(result["firstNameEn"]!);
                                                cubit.setFirstNameAr(result["firstNameAr"]!);
                                              }
                                            : null,
                                        child: Row(
                                          children: [
                                            if (isEditMode) 4.horizontalGap,
                                            if (isEditMode) Icon(Icons.edit, size: 18, color: context.whiteSecondary),
                                            if (isEditMode) 4.horizontalGap,
                                            Expanded(
                                              child: SizedBox(
                                                height: 7.percentOf(context.screenWidth),
                                                child: BlocBuilder<ProfileEditCubit, ProfileEditState>(
                                                  builder: (context, state) {
                                                    return Text(
                                                      context.isArabic
                                                          ? "${cubit.state.firstNameAr != null && cubit.state.firstNameAr!.isNotEmpty ? cubit.state.firstNameAr! : user?.firstname.ar ?? ""} ${cubit.state.lastNameAr != null && cubit.state.lastNameAr!.isNotEmpty ? cubit.state.lastNameAr! : user?.lastname.ar ?? ""}"
                                                          : "${cubit.state.firstNameEn != null && cubit.state.firstNameEn!.isNotEmpty ? cubit.state.firstNameEn! : user?.firstname.en ?? ""} ${cubit.state.lastNameEn != null && cubit.state.lastNameEn!.isNotEmpty ? cubit.state.lastNameEn! : user?.lastname.en ?? ""}",
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: TextStyles.font18Bold.copyWith(color: context.whiteSecondary),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    BlocListener<ProfileEditCubit, ProfileEditState>(
                                      listener: (context, state) {
                                        if (cubit.state.isSuccess!) {
                                          editModeCubit.normalMode();
                                          context.read<UserCubit>().updateUser(
                                            HiveHelper.user?.copyWith(
                                              // faculty: cubit.state.faculty ?? HiveHelper.user?.faculty,
                                              // university: cubit.state.university ?? HiveHelper.user?.university,
                                              // specializations: cubit.state.specializations ?? HiveHelper.user?.specializations ?? null,
                                              lastname: HiveHelper.user?.firstname.copyWith(
                                                en: (cubit.state.lastNameEn != null && cubit.state.lastNameEn!.isNotEmpty) ? cubit.state.lastNameEn : HiveHelper.user?.lastname.en ?? "",
                                                ar: (cubit.state.lastNameAr != null && cubit.state.lastNameAr!.isNotEmpty) ? cubit.state.lastNameAr : HiveHelper.user?.lastname.ar ?? "",
                                              ),
                                              firstname: HiveHelper.user?.firstname.copyWith(
                                                en: (cubit.state.firstNameEn != null && cubit.state.firstNameEn!.isNotEmpty) ? cubit.state.firstNameEn : HiveHelper.user?.firstname.en ?? "",
                                                ar: (cubit.state.firstNameAr != null && cubit.state.firstNameAr!.isNotEmpty) ? cubit.state.firstNameAr : HiveHelper.user?.firstname.ar ?? "",
                                              ),
                                              profilePic: HiveHelper.user?.profilePic.copyWith(
                                                key: cubit.state.newProfilePic?.key ?? HiveHelper.user?.profilePic.key ?? "",
                                                url: cubit.state.newProfilePic?.url ?? HiveHelper.user?.profilePic.url ?? "",
                                              ),
                                              username: HiveHelper.user?.username.copyWith(
                                                en: "${(cubit.state.firstNameEn != null && cubit.state.firstNameEn!.isNotEmpty) ? cubit.state.firstNameEn : HiveHelper.user?.firstname.en ?? ""} ${(cubit.state.lastNameEn != null && cubit.state.lastNameEn!.isNotEmpty) ? cubit.state.lastNameEn : HiveHelper.user?.lastname.en ?? ""}",
                                                ar: "${(cubit.state.firstNameAr != null && cubit.state.firstNameAr!.isNotEmpty) ? cubit.state.firstNameAr : HiveHelper.user?.firstname.ar ?? ""} ${(cubit.state.lastNameAr != null && cubit.state.lastNameAr!.isNotEmpty) ? cubit.state.lastNameAr : HiveHelper.user?.lastname.ar ?? ""}",
                                              ),
                                            ),
                                          );
                                          cubit.backToInit();
                                        }
                                      },
                                      child: InkWell(
                                        onTap: isEditMode
                                            ? () => cubit.updateProfileData()
                                            : (cubit.state.isLoading ?? false)
                                            ? null
                                            : () => editModeCubit.editMode(),
                                        child: Container(
                                          padding: 4.onlyEdgeInsets(left: 16, right: 16),
                                          decoration: BoxDecoration(
                                            borderRadius: 25.allBorderRadius,
                                            border: Border.all(color: context.mainOrange),
                                            gradient: LinearGradient(colors: [context.mainOrange, context.mainDark], begin: Alignment.topCenter, end: Alignment.bottomRight),
                                          ),
                                          child: BlocBuilder<ProfileEditCubit, ProfileEditState>(
                                            builder: (context, state) {
                                              return (state.isLoading ?? false)
                                                  ? 14.lightLoading
                                                  : Row(
                                                      children: [
                                                        Icon(isEditMode ? Icons.save_outlined : Icons.edit, size: 14, color: context.mainDark),
                                                        6.horizontalGap,
                                                        Text(isEditMode ? "save".tr() : "edit".tr(), style: TextStyles.font10Regular),
                                                      ],
                                                    );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          Row(
                            children: [
                              (90.percentOf(25)).percentOf(context.screenWidth).horizontalGap,
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                    top: 8,
                                    bottom: 8,
                                    right: context.isArabic ? (10.percentOf(25)).percentOf(context.screenWidth) + 16 : 8,
                                    left: context.isArabic ? 8 : (10.percentOf(25)).percentOf(context.screenWidth) + 16,
                                  ),
                                  height: 24.percentOf(context.screenWidth),
                                  decoration: BoxDecoration(color: context.mainOrange, borderRadius: 0.onlyBorderRadius(topRight: 25, topLeft: 25)),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [ProfileTopCardWidgets(icon: AppAssets.id, text: "ID: ${user?.code ?? ""}")],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      BlocBuilder<ProfileEditModeCubit, bool>(
                        builder: (context, isEditMode) {
                          return Container(
                            padding: 5.allEdgeInsets,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: context.secondaryWhite),
                            child: InkWell(
                              onTap: isEditMode ? () => updateImageCubit.pickImageFromGallery().then((value) => cubit.profilePic = updateImageCubit.state) : null,
                              child: Container(
                                width: 25.percentOf(context.screenWidth),
                                height: 25.percentOf(context.screenWidth),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: context.secondaryWhite,
                                  border: Border.all(color: context.mainOrange),
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    AnimatedOpacity(
                                      duration: 250.milSec,
                                      opacity: isEditMode ? 0.4 : 1,
                                      child: BlocBuilder<ProfileUpdateImageCubit, File?>(
                                        builder: (context, profilePic) {
                                          return ClipOval(
                                            child: profilePic != null
                                                ? Image.file(profilePic, width: 25.percentOf(context.screenWidth), height: 25.percentOf(context.screenWidth), fit: BoxFit.cover)
                                                : CachedNetworkImageWidget(user?.profilePic.url ?? "", size: 25.percentOf(context.screenWidth)),
                                          );
                                        },
                                      ),
                                    ),
                                    isEditMode ? Icon(Icons.edit, color: context.mainWhite, size: 24) : 0.squareGap,
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
