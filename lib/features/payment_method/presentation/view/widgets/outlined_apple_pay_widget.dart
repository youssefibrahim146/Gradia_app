import 'package:flutter/material.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';

class OutlinedApplePayWidget extends StatelessWidget {
  const OutlinedApplePayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * 0.92;
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 18),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.black),
        color: Colors.white,
      ),
      child: Center(child: Image.asset(AppAssets.applepay)),
    );
  }
}
