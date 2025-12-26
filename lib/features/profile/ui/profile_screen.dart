import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/shared/widgets/cached_network_image_widget.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/profile/logic/profile_edit_mode_cubit/profile_edit_mode_cubit.dart';
import 'package:gradia/features/profile/ui/widgets/profile_bottom_card_widget.dart';
import 'package:gradia/features/profile/ui/widgets/profile_top_card_widget.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    UserProfileResponseDataModel user = HiveHelper.user!;
    ProfileEditModeCubit editModeCubit = context.read<ProfileEditModeCubit>();

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.verticalGap,
              DefaultAppBar(),
              16.verticalGap,
              Stack(
                children: [
                  Column(
                    children: [
                      (80.percentOf(25)).percentOf(context.screenWidth).verticalGap,
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(top: (35.percentOf(25)).percentOf(context.screenWidth) + 16, left: 16, right: 16, bottom: 16),
                        decoration: BoxDecoration(
                          borderRadius: 0.onlyBorderRadius(bottomRight: 25, bottomLeft: 25, topLeft: 25),
                          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, stops: [0.2, 1], colors: [ColorsManager.secondary, ColorsManager.primary]),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            25.verticalGap,
                            Text("University", style: TextStyles.font12Bold),
                            8.verticalGap,
                            Center(
                              child: Text(user.university, style: TextStyles.font14Bold.copyWith(color: ColorsManager.white)),
                            ),
                            40.verticalGap,
                            ProfileBottomCardWidgets(title: "Specializations", text: user.specializations.map((specialization) => specialization).toList().join(" - ")),
                            40.verticalGap,
                            Text("Personal Information", style: TextStyles.font16Bold),
                            16.verticalGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(AppAssets.phone),
                                      4.horizontalGap,
                                      Expanded(
                                        child: RichText(
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          text: TextSpan(
                                            text: "Phone: ",
                                            style: TextStyles.font10Bold,
                                            children: [TextSpan(text: user.phone, style: TextStyles.font10Regular.copyWith())],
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
                                      SvgPicture.asset(AppAssets.gmail),
                                      4.horizontalGap,
                                      Expanded(
                                        child: RichText(
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          text: TextSpan(
                                            text: "Email: ",
                                            style: TextStyles.font10Bold,
                                            children: [TextSpan(text: user.email, style: TextStyles.font10Regular.copyWith())],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SizedBox(
                        child: Row(
                          children: [
                            25.percentOf(context.screenWidth).horizontalGap,
                            Expanded(
                              child: SizedBox(
                                height: 7.percentOf(context.screenWidth),
                                child: Text(
                                  user.username.en,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyles.font18Bold.copyWith(color: ColorsManager.secondary),
                                ),
                              ),
                            ),
                            BlocBuilder<ProfileEditModeCubit, bool>(
                              builder: (context, state) {
                                return InkWell(
                                  onTap: state ? () {} : () => editModeCubit.toggleEditMode(),
                                  child: Container(
                                    padding: 4.onlyEdgeInsets(left: 16, right: 16),
                                    decoration: BoxDecoration(
                                      borderRadius: 25.allBorderRadius,
                                      border: Border.all(color: ColorsManager.primary),
                                      gradient: LinearGradient(colors: [ColorsManager.primary, ColorsManager.secondary], begin: Alignment.topCenter, end: Alignment.bottomRight),
                                    ),
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(state ? AppAssets.save : AppAssets.edit, height: 14),
                                        6.horizontalGap,
                                        Text(state ? AppStrings.save : AppStrings.edit, style: TextStyles.font10Regular),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          (90.percentOf(25)).percentOf(context.screenWidth).horizontalGap,
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.only(left: (10.percentOf(25)).percentOf(context.screenWidth) + 16, top: 8, right: 8, bottom: 8),
                              height: 24.percentOf(context.screenWidth),
                              decoration: BoxDecoration(color: ColorsManager.secondary, borderRadius: 0.onlyBorderRadius(topRight: 25, topLeft: 25)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  ProfileTopCardWidgets(icon: AppAssets.faculty, text: user.faculty),
                                  ProfileTopCardWidgets(icon: AppAssets.id, text: "ID: ${user.code}"),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  BlocBuilder<ProfileEditModeCubit, bool>(
                    builder: (context, state) {
                      return Container(
                        padding: 5.allEdgeInsets,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: ColorsManager.white),
                        child: Container(
                          width: 25.percentOf(context.screenWidth),
                          height: 25.percentOf(context.screenWidth),
                          decoration: BoxDecoration(shape: BoxShape.circle, color: ColorsManager.primary),
                          child: Opacity(
                            opacity: state ? 0.5 : 1,
                            child: ClipOval(child: CachedNetworkImageWidget(user.profilePic, size: 25.percentOf(context.screenWidth))),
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
