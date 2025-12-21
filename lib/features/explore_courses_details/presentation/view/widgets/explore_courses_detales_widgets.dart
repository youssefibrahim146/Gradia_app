import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class ExploreCoursesDetalesWidgets extends StatelessWidget {
  const ExploreCoursesDetalesWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 170,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: ColorsManager.primary, width: 5),
          ),
          child: Center(
            child: Text(
              'Image',
              style: TextStyles.font20ExtraBold.copyWith(
                fontWeight: FontWeight.bold,
                color: ColorsManager.secondary,
              ),
            ),
          ),
        ),
        18.margin,
        Text(
          AppStrings.courseCode,
          style: TextStyles.font15semiBold.copyWith(
            fontWeight: FontWeight.bold,
            color: ColorsManager.black,
          ),
        ),
        8.margin,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(
                text: '# ',
                style: TextStyles.font25semiBold.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.primary,
                ),
                children: [
                  TextSpan(
                    text: 'M269',
                    style: TextStyles.font25semiBold.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        14.margin,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Divider(color: theme.colorScheme.primary),
        ),

        10.margin,

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AssetManager.user),
            8.margin,
            Text(
              AppStrings.teacherID,
              style: TextStyles.font15semiBold.copyWith(
                fontWeight: FontWeight.bold,
                color: ColorsManager.black,
              ),
            ),
            12.margin,
            SvgPicture.asset(AssetManager.idbadge3),
            6.margin,
            Text(
              '5A21QB4',
              style: TextStyles.font12Bold.copyWith(
                fontSize: 13,
                color: ColorsManager.primary,
              ),
            ),
          ],
        ),
        8.margin,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Divider(color: theme.colorScheme.primary),
        ),

        10.margin,
        Text(
          AppStrings.courseDescription,
          style: TextStyles.font15semiBold.copyWith(
            fontWeight: FontWeight.bold,
            color: ColorsManager.black,
          ),
        ),
        10.margin,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            '#',
            style: TextStyles.font12.copyWith(
              fontWeight: FontWeight.bold,
              color: ColorsManager.primary,
            ),
          ),
        ),
        8.margin,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Vorem ipsum dolor sit amet, consectetur adipiscing elit.Vorem ipsum dolor sit amet, consectetur adipiscing elit.',
            style: TextStyles.font12Medium.copyWith(
              fontSize: 9,
              color: ColorsManager.lightGray18,
            ),
          ),
        ),
        8.margin,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Divider(color: theme.colorScheme.primary),
        ),
        4.margin,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AssetManager.video),
              8.margin,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      'Press Here To play  ',
                      style: TextStyles.font12Bold.copyWith(
                        color: theme.textTheme.bodySmall?.color,
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      'Free Preview Session ',
                      style: TextStyles.font12Bold.copyWith(
                        color: ColorsManager.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: ColorsManager.primary,
                        decorationThickness: 1.8,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        8.margin,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Divider(color: theme.colorScheme.primary),
        ),

        14.margin,

        Text(
          AppStrings.coursePrice,
          style: TextStyles.font15semiBold.copyWith(
            fontWeight: FontWeight.bold,
            color: ColorsManager.black,
          ),
        ),
        10.margin,
        Center(
          child: RichText(
            text: TextSpan(
              text: '100 ',
              style: TextStyles.font20SemiBold.copyWith(
                fontWeight: FontWeight.bold,
                color: ColorsManager.primary,
              ),
              children: [
                TextSpan(
                  text: 'KWD',
                  style: TextStyles.font20SemiBold.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
