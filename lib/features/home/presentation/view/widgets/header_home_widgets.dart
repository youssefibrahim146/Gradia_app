import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';

class HeaderHomeWidgets extends StatelessWidget {
  const HeaderHomeWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        20.verticalGap,

        Row(
          children: [
            InkWell(
              onTap: () {
                context.toNamed(Routes.profile);
              },
              child: const CircleAvatar(radius: 22, backgroundImage: AssetImage("assets/images/user.png")),
            ),

            12.horizontalGap,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Computer Science & Information Technology", style: TextStyles.font10Bold.copyWith(color: ColorsManager.lightGray4)),
                Text(
                  "Rawan Diaa",
                  style: TextStyles.font14SemiBold.copyWith(fontWeight: FontWeight.bold, color: theme.textTheme.bodySmall?.color),
                ),
                Row(
                  children: [
                    SvgPicture.asset(AppAssets.idBadge),
                    2.horizontalGap,
                    Text(
                      "SAJ1084",
                      style: TextStyles.font10Regular.copyWith(fontWeight: FontWeight.w500, color: ColorsManager.primary),
                    ),
                  ],
                ),
              ],
            ),

            const Spacer(),

            InkWell(
              onTap: () {
                context.toNamed(Routes.exploreCourses);
              },
              child: SvgPicture.asset(AppAssets.search),
            ),
            5.horizontalGap,
            InkWell(
              onTap: () {
                context.toNamed(Routes.settings);
              },
              child: SvgPicture.asset(AppAssets.settings),
            ),
          ],
        ),
      ],
    );
  }
}
