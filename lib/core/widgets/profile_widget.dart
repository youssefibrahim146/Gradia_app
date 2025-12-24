import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Personal Information", style: AppTextStyles.font16Bold),

        16.margin,

        Row(
          children: [
            Row(
              children: [
                SvgPicture.asset(AssetManager.phone),
                4.margin,
                RichText(
                  text: TextSpan(
                    text: 'Phone Number:',
                    style: AppTextStyles.font10Bold.copyWith(),
                    children: [TextSpan(text: '01084764656', style: AppTextStyles.font10Regular.copyWith())],
                  ),
                ),
              ],
            ),
            10.margin,
            Row(
              children: [
                SvgPicture.asset(AssetManager.gmail),
                4.margin,
                RichText(
                  text: TextSpan(
                    text: 'Email:',
                    style: AppTextStyles.font10Bold.copyWith(),
                    children: [TextSpan(text: 'email@gmail.com ', style: AppTextStyles.font10Regular.copyWith())],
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
