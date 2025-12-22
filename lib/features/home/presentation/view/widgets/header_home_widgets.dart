import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class HeaderHomeWidgets extends StatelessWidget {
  const HeaderHomeWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        20.margin,

        Row(
          children: [
            InkWell(
              onTap: () {
                context.pushNamed(StringRoute.profile);
              },
              child: const CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage("assets/images/user.png"),
              ),
            ),

            12.margin,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Computer Science & Information Technology",
                  style: TextStyles.font10Bold.copyWith(
                    color: ColorsManager.lightGray4,
                  ),
                ),
                Text(
                  "Rawan Diaa",
                  style: TextStyles.font15semiBold.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.bodySmall?.color,
                  ),
                ),
                Row(
                  children: [
                    SvgPicture.asset(AssetManager.idBadge),
                    2.margin,
                    Text(
                      "SAJ1084",
                      style: TextStyles.font10.copyWith(
                        fontWeight: FontWeight.w500,
                        color: ColorsManager.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const Spacer(),

            InkWell(
              onTap: () {
                context.pushNamed(StringRoute.exploreCourses);
              },
              child: SvgPicture.asset(AssetManager.search),
            ),
            5.margin,
            InkWell(
              onTap: () {
                context.pushNamed(StringRoute.settings);
              },
              child: SvgPicture.asset(AssetManager.settings),
            ),
          ],
        ),
      ],
    );
  }
}
