import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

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
    return Hero(
      tag: "button",
      child: Card(
        elevation: 0,
        color: context.transparent,
        child: SizedBox(
          width: width ?? 80.percentOf(context.screenWidth),
          height: height ?? 43,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              backgroundColor: background ?? context.mainOrange,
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
            child: title is Widget ? title : Text(title, style: TextStyles.font16Bold.copyWith(color: textColor ?? context.mainWhite)),
          ),
        ),
      ),
    );
  }
}
