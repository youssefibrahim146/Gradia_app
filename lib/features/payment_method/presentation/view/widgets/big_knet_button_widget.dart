import 'package:flutter/material.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/theming/colors.dart';

class BigKnetButtonWidget extends StatelessWidget {
  const BigKnetButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * 0.92;
    return Container(
      width: width,
      height: 86,
      margin: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: ColorsManager.blue,
        borderRadius: BorderRadius.circular(15),
      ),
      alignment: Alignment.center,
      child: Image.asset(AssetManager.netpay),
    );
  }
}
