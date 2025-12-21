import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class BottomLinearGradient extends StatelessWidget {
  const BottomLinearGradient({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: () {},
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              colors: [ColorsManager.secondary, ColorsManager.primary],
            ),
          ),
          child: Center(
            child: Text(
              AppStrings.viewCertificate,
              style: TextStyles.font18Bold.copyWith(color: ColorsManager.white),
            ),
          ),
        ),
      ),
    );
  }
}
