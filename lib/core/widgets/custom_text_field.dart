import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  final bool isSelect;
  final List<String>? options;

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
    this.keyboardType,
    this.inputFormatters,

    this.isSelect = false,
    this.options,
  });

  void _openSelectSheet(BuildContext context) {
    if (options == null || options!.isEmpty) return;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: options!.map((item) {
            return ListTile(
              title: Text(item),
              onTap: () {
                controller?.text = item;
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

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
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,

            readOnly: isSelect ? true : (readOnly ?? false),

            onTap: isSelect ? () => _openSelectSheet(context) : onTap,

            obscureText: isPassword ?? false,
            decoration: InputDecoration(
              hintText: hintText ?? "",
              hintStyle: TextStyles.font12regular.copyWith(
                color: ColorsManager.grey,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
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
              prefixIcon: prefixIcon,
              suffixIcon:
                  suffixIcon ??
                  (isSelect
                      ? const Icon(
                          Icons.arrow_drop_down,
                          color: ColorsManager.lightGray2,
                        )
                      : null),
            ),
          ),
        ),
      ],
    );
  }
}
