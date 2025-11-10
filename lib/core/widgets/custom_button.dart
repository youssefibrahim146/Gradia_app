import 'package:flutter/material.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final GlobalKey<FormState>? formKey;
  final VoidCallback? onValid;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    this.formKey,
    this.onValid,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width * 0.8,
      height: height ?? 43,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.only(left: 10, right: 10),
          backgroundColor: ColorsManager.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: () {
          if (formKey == null) {
            if (onValid != null) onValid!();
          } else {
            if (formKey!.currentState != null &&
                formKey!.currentState!.validate()) {
              if (onValid != null) onValid!();
            }
          }
        },
        child: Text(
          text,
          style: TextStyles.font16Bold.copyWith(color: ColorsManager.white),
        ),
      ),
    );
  }
}
