import 'package:flutter/material.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final Widget? label;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final double? width;
  final double? height;
  final bool? isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool? readOnly;
  final Function()? onTap;

  const CustomTextField({
    super.key,
    this.hintText,
    this.readOnly,
    this.onTap,
    this.suffixIcon,
    this.width,
    this.height,
    this.isPassword,
    this.controller,
    this.prefixIcon,
    this.label,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) label!,
        4.margin,
        SizedBox(
          width: width ?? MediaQuery.of(context).size.width * 0.8,
          height: height ?? 40,
          child: TextFormField(
            controller: controller,
            validator: validator,
            autofocus: false,
            obscureText: isPassword ?? false,
            readOnly: readOnly ?? false,
            onTap: onTap,
            decoration: InputDecoration(
              hintText: hintText ?? "",
              hintStyle: TextStyles.font12regular.copyWith(
                color: ColorsManager.grey,
              ),

              contentPadding: EdgeInsets.symmetric(horizontal: 16),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(
                  color: ColorsManager.grey,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: BorderSide(
                  color: ColorsManager.secondary,
                  width: 1,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(color: Colors.red, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: const BorderSide(color: Colors.red, width: 1),
              ),
              filled: false,
              fillColor: const Color(0xffF7F8F9),

              prefixIcon: prefixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(left: 5, top: 12, bottom: 12),
                      child: prefixIcon,
                    )
                  : null,

              suffixIcon: suffixIcon,
            ),
          ),
        ),
      ],
    );
  }
}
