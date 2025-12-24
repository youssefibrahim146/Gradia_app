import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Personal Information", style: TextStyles.font16Bold),

        16.verticalGap,

        Row(
          children: [
            Row(
              children: [
                SvgPicture.asset(AppAssets.phone),
                4.horizontalGap,
                RichText(
                  text: TextSpan(
                    text: 'Phone Number:',
                    style: TextStyles.font10Bold.copyWith(),
                    children: [TextSpan(text: '01084764656', style: TextStyles.font10Regular.copyWith())],
                  ),
                ),
              ],
            ),
            10.verticalGap,
            Row(
              children: [
                SvgPicture.asset(AppAssets.gmail),
                4.horizontalGap,
                RichText(
                  text: TextSpan(
                    text: 'Email:',
                    style: TextStyles.font10Bold.copyWith(),
                    children: [TextSpan(text: 'email@gmail.com ', style: TextStyles.font10Regular.copyWith())],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
