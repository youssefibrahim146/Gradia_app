import 'package:flutter/material.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class LeftLoginWidget extends StatelessWidget {
  const LeftLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Column(
      children: [
        40.margin,
        Align(
          alignment: Alignment.bottomLeft,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Image.asset(
                AssetManager.frameAuth,
                fit: BoxFit.cover,
                height: 150,
                width: 200,
                color: isDarkMode ? Colors.black : null,
                colorBlendMode: isDarkMode ? BlendMode.saturation : null,
              ),
              Positioned(
                left: 110,
                bottom: 10,
                child: RichText(
                  text: TextSpan(
                    text: 'Developed By ',
                    style: TextStyles.font12regular.copyWith(
                      color: ColorsManager.primary,
                    ),
                    children: [
                      TextSpan(
                        text: 'Heda Firm',
                        style: TextStyles.font12Medium.copyWith(
                          color: ColorsManager.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
