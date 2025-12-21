import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';

import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/bottom_course.dart';
import 'package:gradia/core/widgets/header_gradia_app.dart';
import 'package:gradia/features/package_selection/presentation/view/widgets/package_selction_widget.dart';

import 'package:gradia/features/package_selection/presentation/view/widgets/section_card_widget.dart';
import 'package:gradia/features/package_selection/presentation/view/widgets/select_all_widget.dart';
import 'package:gradia/features/package_selection/presentation/view_model/cubit/packege_selection_cubit.dart';
import 'package:gradia/features/package_selection/presentation/view_model/cubit/packege_selection_state.dart';

class PackageSelctionScreen extends StatelessWidget {
  const PackageSelctionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: BlocBuilder<PackegeSelectionCubit, PackegeSelectionState>(
          builder: (context, state) {
            var cubit = context.read<PackegeSelectionCubit>();

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.margin,
                  HeaderGradiaApp(),
                  16.margin,

                  Center(
                    child: Text(
                      "M269 Payment Details",
                      style: TextStyles.font18Bold.copyWith(
                        fontSize: 20,
                        color: ColorsManager.secondary,
                      ),
                    ),
                  ),

                  16.margin,
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: ColorsManager.primary,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        PackageSelctionWidget(),
                        20.margin,

                        SelectAllWidget(),
                        15.margin,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: state.selectAll,
                              activeColor: ColorsManager.primary,
                              onChanged: (v) => cubit.toggleSelectAll(v!),
                            ),
                            Text(
                              "Select all",
                              style: TextStyles.font12Medium.copyWith(
                                color: ColorsManager.black,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),

                        10.margin,

                        SectionCardWidget(
                          title: AppStrings.section1,
                          isSelected: state.sections[0],
                          onTap: () => cubit.toggleSection(0),
                        ),

                        SectionCardWidget(
                          title: AppStrings.section2,
                          isSelected: state.sections[1],
                          onTap: () => cubit.toggleSection(1),
                        ),

                        SectionCardWidget(
                          title: AppStrings.section3,
                          isSelected: state.sections[2],
                          onTap: () => cubit.toggleSection(2),
                        ),
                      ],
                    ),
                  ),

                  40.margin,

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      gradient: state.total == 0
                          ? LinearGradient(
                              colors: [
                                ColorsManager.lightGray12,
                                ColorsManager.lightGray12,
                              ],
                            )
                          : LinearGradient(
                              colors: [
                                ColorsManager.primary,
                                ColorsManager.secondary,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                      color: ColorsManager.lightGray12,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppStrings.checkout,
                            style: TextStyles.font18Bold.copyWith(
                              color: state.total == 0
                                  ? ColorsManager.lightGray13
                                  : ColorsManager.white,
                            ),
                          ),
                          4.margin,
                          SvgPicture.asset(
                            AssetManager.arrowbottompath,
                            color: state.total != 0
                                ? ColorsManager.black
                                : null,
                          ),
                          4.margin,
                          SvgPicture.asset(
                            AssetManager.arrowbottompath,
                            color: state.total != 0
                                ? ColorsManager.black
                                : null,
                          ),
                          4.margin,
                          SvgPicture.asset(
                            AssetManager.arrowbottompath,
                            color: state.total != 0
                                ? ColorsManager.black
                                : null,
                          ),
                          4.margin,
                          SvgPicture.asset(
                            AssetManager.arrowbottompath,
                            color: state.total != 0
                                ? ColorsManager.black
                                : null,
                          ),
                          4.margin,
                          SvgPicture.asset(
                            AssetManager.arrowbottompath,
                            color: state.total != 0
                                ? ColorsManager.black
                                : null,
                          ),
                          2.margin,

                          Text(
                            '${state.total} ',
                            style: TextStyles.font18Bold.copyWith(
                              color: state.total == 0
                                  ? ColorsManager.lightGray13
                                  : ColorsManager.black,
                            ),
                          ),
                          Text(
                            AppStrings.kWD,
                            style: TextStyles.font18Bold.copyWith(
                              color: state.total == 0
                                  ? ColorsManager.lightGray14
                                  : ColorsManager.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  15.margin,
                  BottomCourse(),

                  40.margin,
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
