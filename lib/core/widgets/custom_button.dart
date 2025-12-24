import 'package:flutter/material.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  final dynamic title;
  final double? width;
  final double? height;
  final Color? textColor;
  final Color? background;
  final VoidCallback? onValid;
  final VoidCallback? onClick;
  final GlobalKey<FormState>? formKey;

  const CustomButton({super.key, required this.title, this.formKey, this.onValid, this.onClick, this.width, this.height, this.textColor, this.background});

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
          onClick?.call();
          if (formKey == null) {
            onValid?.call();
          } else {
            if (formKey!.currentState?.validate() ?? false) {
              onValid?.call();
            }
          }
        },
        child: title is Widget ? title : Text(title, style: AppTextStyles.font16Bold.copyWith(color: textColor ?? ColorsManager.white)),
      ),
    );
  }
}
