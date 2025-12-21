import 'package:flutter/material.dart';

import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final GlobalKey<FormState>? formKey;
  final VoidCallback? onValid;
  final double? width;
  final double? height;
  final Color? textColor;
  final Color? background;
  const CustomButton({
    Key? key,
    required this.text,
    this.formKey,
    this.onValid,
    this.width,
    this.height,
    this.textColor,
    this.background,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width * 0.8,
      height: height ?? 43,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          backgroundColor: background ?? ColorsManager.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: () {
          if (formKey == null) {
            onValid?.call();
          } else {
            if (formKey!.currentState?.validate() ?? false) {
              onValid?.call();
            }
          }
        },
        child: Text(
          text,

          style: TextStyles.font16Bold.copyWith(
            color: textColor ?? ColorsManager.white,
          ),
        ),
      ),
    );
  }
}
