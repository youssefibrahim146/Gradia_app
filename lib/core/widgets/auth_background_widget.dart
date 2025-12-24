import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class AuthBackgroundWidget extends StatelessWidget {
  const AuthBackgroundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.screenHeight,
      child: Column(
        children: [
          Spacer(),
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Align(
                alignment: Alignment.bottomLeft,
                child: Image.asset(
                  AppAssets.frameAuth,
                  fit: BoxFit.cover,
                  width: 60.percentOf(context.screenWidth),
                  color: context.theme.brightness == Brightness.dark ? Colors.black : null,
                  colorBlendMode: context.theme.brightness == Brightness.dark ? BlendMode.saturation : null,
                ),
              ),
              Padding(
                padding: 12.bottomEdgeInsets,
                child: RichText(
                  text: TextSpan(
                    text: "Developed By ",
                    style: AppTextStyles.font12Regular.copyWith(color: ColorsManager.primary),
                    children: [
                      TextSpan(
                        text: "Heda Firm",
                        style: AppTextStyles.font12Medium.copyWith(color: ColorsManager.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
