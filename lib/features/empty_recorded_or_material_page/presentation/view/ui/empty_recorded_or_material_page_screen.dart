import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/features/empty_recorded_or_material_page/presentation/view/widgets/header_empty_recorded_or_material_page_widget.dart';

class EmptyRecordedOrMaterialPageScreen extends StatelessWidget {
  const EmptyRecordedOrMaterialPageScreen({super.key});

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
              16.margin,
              const HeaderEmptyRecordedOrMaterialPageWidget(),
              36.margin,
              Center(
                child: Text(
                  AppStrings.noMaterialsFound,
                  style: TextStyles.font20Medium.copyWith(
                    color: ColorsManager.primary,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Righteous',
                  ),
                ),
              ),
              16.margin,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Center(child: Image.asset(AssetManager.error)),
              ),
              Center(
                child: Text(
                  AppStrings.bePreparedandkeepaneyeoutforany,
                  style: TextStyles.font18Medium.copyWith(
                    color: ColorsManager.primary,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Righteous',
                  ),
                ),
              ),
              Center(
                child: Text(
                  AppStrings.newrecordingsormaterials,
                  style: TextStyles.font20Medium.copyWith(
                    color: ColorsManager.primary,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Righteous',
                  ),
                ),
              ),
              60.margin,
              Align(
                alignment: Alignment.bottomRight,
                child: SvgPicture.asset(AssetManager.helpCenter),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
