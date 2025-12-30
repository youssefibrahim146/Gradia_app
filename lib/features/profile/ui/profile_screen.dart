import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/shared/widgets/cached_network_image_widget.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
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
    UserProfileResponseDataModel user = HiveHelper.user!;
    ProfileEditCubit cubit = context.read<ProfileEditCubit>();
    ProfileEditModeCubit editModeCubit = context.read<ProfileEditModeCubit>();
    ProfileUpdateImageCubit updateImageCubit = context
        .read<ProfileUpdateImageCubit>();

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultAppBar(),
              25.verticalGap,
              Stack(
                children: [
                  Column(
                    children: [
                      (80.percentOf(
                        25,
                      )).percentOf(context.screenWidth).verticalGap,
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(
                          top:
                              (35.percentOf(
                                25,
                              )).percentOf(context.screenWidth) +
                              16,
                          left: 16,
                          right: 16,
                          bottom: 16,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: 0.onlyBorderRadius(
                            bottomRight: 25,
                            bottomLeft: 25,
                            topLeft: 25,
                          ),
                          border: Border.all(color: context.mainOrange),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: [0.2, 1],
                            colors: [context.mainOrange, context.mainDark],
                          ),
                        ),
                        child: BlocBuilder<ProfileEditModeCubit, bool>(
                          builder: (context, isEditMode) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                25.verticalGap,
                                InkWell(
                                  onTap: isEditMode
                                      ? () {
                                          showEditFieldBottomSheet(
                                            context: context,
                                            title: "University",
                                            initialValue: user.university,
                                            onSave: (value) {
                                              cubit.university = value;
                                            },
                                          );
                                        }
                                      : null,
                                  child: Row(
                                    children: [
                                      if (isEditMode) 4.horizontalGap,
                                      if (isEditMode)
                                        Icon(
                                          Icons.edit,
                                          size: 12,
                                          color: context.whiteSecondary,
                                        ),
                                      if (isEditMode) 4.horizontalGap,
                                      Text(
                                        "University",
                                        style: TextStyles.font12Bold.copyWith(
                                          color: context.mainWhite,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                8.verticalGap,
                                BlocBuilder<ProfileEditCubit, ProfileEditState>(
                                  builder: (context, state) {
                                    UserProfileResponseDataModel user =
                                        HiveHelper.user!;
                                    return Center(
                                      child: Text(
                                        user.university,
                                        style: TextStyles.font14Bold.copyWith(
                                          color: context.mainWhite,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                40.verticalGap,
                                InkWell(
                                  onTap: isEditMode
                                      ? () {
                                          showEditFieldBottomSheet(
                                            context: context,
                                            title: "Specializations",
                                            initialValue: user.specializations
                                                .join(' - '),
                                            onSave: (value) {
                                              cubit.specializations = value
                                                  .split(' - ')
                                                  .map((e) => e.trim())
                                                  .toList();
                                            },
                                          );
                                        }
                                      : null,
                                  child: Row(
                                    children: [
                                      if (isEditMode) 4.horizontalGap,
                                      if (isEditMode)
                                        Icon(
                                          Icons.edit,
                                          size: 12,
                                          color: context.whiteSecondary,
                                        ),
                                      if (isEditMode) 4.horizontalGap,
                                      Text(
                                        "Specializations",
                                        style: TextStyles.font12Bold.copyWith(
                                          color: context.mainWhite,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                8.verticalGap,
                                BlocBuilder<ProfileEditCubit, ProfileEditState>(
                                  builder: (context, state) {
                                    UserProfileResponseDataModel user =
                                        HiveHelper.user!;
                                    return Center(
                                      child: Text(
                                        user.specializations
                                            .map(
                                              (specialization) =>
                                                  specialization,
                                            )
                                            .toList()
                                            .join(" - "),
                                        style: TextStyles.font14Bold.copyWith(
                                          color: context.mainWhite,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                40.verticalGap,
                                Text(
                                  "Personal Information",
                                  style: TextStyles.font16Bold.copyWith(
                                    color: context.mainWhite,
                                  ),
                                ),
                                16.verticalGap,
                                Row(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          SvgPicture.asset(
                                            AppAssets.phone,
                                            colorFilter: ColorFilter.mode(
                                              context.mainOrange,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                          4.horizontalGap,
                                          Expanded(
                                            child: RichText(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              text: TextSpan(
                                                text: "Phone: ",
                                                style: TextStyles.font10Bold,
                                                children: [
                                                  TextSpan(
                                                    text: user.phone,
                                                    style: TextStyles
                                                        .font10Regular
                                                        .copyWith(),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 16,
                                      child: VerticalDivider(width: 20),
                                    ),
                                    Expanded(
                                      child: Row(
                                        children: [
                                          SvgPicture.asset(
                                            AppAssets.gmail,
                                            colorFilter: ColorFilter.mode(
                                              context.mainOrange,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                          4.horizontalGap,
                                          Expanded(
                                            child: RichText(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              text: TextSpan(
                                                text: "Email: ",
                                                style: TextStyles.font10Bold,
                                                children: [
                                                  TextSpan(
                                                    text: user.email,
                                                    style: TextStyles
                                                        .font10Regular
                                                        .copyWith(),
                                                  ),
                                                ],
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
                                    onTap: isEditMode
                                        ? () {
                                            showEditFieldBottomSheet(
                                              context: context,
                                              title: "First Name",
                                              initialValue: user.username.en,
                                              onSave: (value) {
                                                cubit.firstNameEn = value;
                                              },
                                            );
                                          }
                                        : null,
                                    child: Row(
                                      children: [
                                        if (isEditMode) 4.horizontalGap,
                                        if (isEditMode)
                                          Icon(
                                            Icons.edit,
                                            size: 18,
                                            color: context.whiteSecondary,
                                          ),
                                        if (isEditMode) 4.horizontalGap,
                                        Expanded(
                                          child: SizedBox(
                                            height: 7.percentOf(
                                              context.screenWidth,
                                            ),
                                            child: Text(
                                              user.username.en,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyles.font18Bold
                                                  .copyWith(
                                                    color:
                                                        context.whiteSecondary,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                InkWell(
                                  onTap: isEditMode
                                      ? () => cubit.updateProfileData().then(
                                          (_) => cubit.state.whenOrNull(
                                            success: (_) =>
                                                editModeCubit.toggleEditMode(),
                                          ),
                                        )
                                      : () => editModeCubit.toggleEditMode(),
                                  child: Container(
                                    padding: 4.onlyEdgeInsets(
                                      left: 16,
                                      right: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: 25.allBorderRadius,
                                      border: Border.all(
                                        color: context.mainOrange,
                                      ),
                                      gradient: LinearGradient(
                                        colors: [
                                          context.mainOrange,
                                          context.mainDark,
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomRight,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          isEditMode
                                              ? Icons.save_outlined
                                              : Icons.edit,
                                          size: 14,
                                          color: context.mainDark,
                                        ),
                                        6.horizontalGap,
                                        Text(
                                          isEditMode
                                              ? AppStrings.save
                                              : AppStrings.edit,
                                          style: TextStyles.font10Regular,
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
                      Row(
                        children: [
                          (90.percentOf(
                            25,
                          )).percentOf(context.screenWidth).horizontalGap,
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.only(
                                left:
                                    (10.percentOf(
                                      25,
                                    )).percentOf(context.screenWidth) +
                                    16,
                                top: 8,
                                right: 8,
                                bottom: 8,
                              ),
                              height: 24.percentOf(context.screenWidth),
                              decoration: BoxDecoration(
                                color: context.mainOrange,
                                borderRadius: 0.onlyBorderRadius(
                                  topRight: 25,
                                  topLeft: 25,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ProfileTopCardWidgets(
                                    icon: AppAssets.faculty,
                                    text: user.faculty,
                                  ),
                                  ProfileTopCardWidgets(
                                    icon: AppAssets.id,
                                    text: "ID: ${user.code}",
                                  ),
                                ],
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
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.secondaryWhite,
                        ),
                        child: InkWell(
                          onTap: isEditMode
                              ? () => updateImageCubit
                                    .pickImageFromGallery()
                                    .then(
                                      (value) => cubit.profilePic =
                                          updateImageCubit.state,
                                    )
                              : null,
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
                                  child:
                                      BlocBuilder<
                                        ProfileUpdateImageCubit,
                                        File?
                                      >(
                                        builder: (context, profilePic) {
                                          return ClipOval(
                                            child: profilePic != null
                                                ? Image.file(
                                                    profilePic,
                                                    width: 25.percentOf(
                                                      context.screenWidth,
                                                    ),
                                                    height: 25.percentOf(
                                                      context.screenWidth,
                                                    ),
                                                    fit: BoxFit.cover,
                                                  )
                                                : CachedNetworkImageWidget(
                                                    user.profilePic.url,
                                                    size: 25.percentOf(
                                                      context.screenWidth,
                                                    ),
                                                  ),
                                          );
                                        },
                                      ),
                                ),
                                isEditMode
                                    ? Icon(
                                        Icons.edit,
                                        color: context.mainWhite,
                                        size: 24,
                                      )
                                    : 0.squareGap,
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
