import 'package:flutter/material.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';

class BigKnetButtonWidget extends StatelessWidget {
  const BigKnetButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * 0.92;
    return Container(
      width: width,
      height: 86,
      margin: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(color: AppColors.blue, borderRadius: BorderRadius.circular(15)),
      alignment: Alignment.center,
      child: Image.asset(AppAssets.netpay),
    );
  }
}
