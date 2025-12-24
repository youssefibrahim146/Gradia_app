import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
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
              16.verticalGap,
              const HeaderEmptyRecordedOrMaterialPageWidget(),
              36.verticalGap,
              Center(
                child: Text(
                  AppStrings.noMaterialsFound,
                  style: TextStyles.font20Medium.copyWith(color: ColorsManager.primary, fontWeight: FontWeight.w400, fontFamily: 'Righteous'),
                ),
              ),
              16.verticalGap,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Center(child: Image.asset(AppAssets.error)),
              ),
              Center(
                child: Text(
                  AppStrings.bePreparedandkeepaneyeoutforany,
                  style: TextStyles.font18Medium.copyWith(color: ColorsManager.primary, fontWeight: FontWeight.w400, fontFamily: 'Righteous'),
                ),
              ),
              Center(
                child: Text(
                  AppStrings.newrecordingsormaterials,
                  style: TextStyles.font20Medium.copyWith(color: ColorsManager.primary, fontWeight: FontWeight.w400, fontFamily: 'Righteous'),
                ),
              ),
              60.verticalGap,
              Align(alignment: Alignment.bottomRight, child: SvgPicture.asset(AppAssets.helpCenter)),
            ],
          ),
        ),
      ),
    );
  }
}
