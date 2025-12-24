import 'package:flutter/material.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class PaymentCardRowWidget extends StatelessWidget {
  const PaymentCardRowWidget({Key? key, required this.context, required this.leading, required this.title, required this.subtitle}) : super(key: key);
  final BuildContext context;
  final Widget leading;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final containerWidth = width * 0.92;
    return Column(
      children: [
        Container(
          height: 70,
          width: containerWidth,
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          margin: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: ColorsManager.black),
            color: Colors.white,
          ),
          child: Row(
            children: [
              leading,
              8.margin,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    16.margin,
                    Text(title, style: AppTextStyles.font12Medium.copyWith(fontSize: 13, color: ColorsManager.black)),
                    2.margin,
                    Text(subtitle, style: AppTextStyles.font12Medium.copyWith(fontSize: 10, color: ColorsManager.primary)),
                  ],
                ),
              ),
              10.margin,
              RichText(
                text: TextSpan(
                  text: '....',
                  style: AppTextStyles.font20Medium.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.black),
                  children: [
                    TextSpan(
                      text: '1234',
                      style: AppTextStyles.font20Medium.copyWith(fontSize: 13, color: ColorsManager.black),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
