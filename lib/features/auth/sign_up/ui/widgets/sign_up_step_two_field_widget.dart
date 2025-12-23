import 'package:flutter/material.dart';
import 'package:gradia/core/widgets/text_form_field_with_title_widget.dart';

class SignUpStepTwoFieldWidget extends StatelessWidget {
  final String hint;
  final String label;
  final bool isTaped;
  final String initValue;
  final Widget? suffixIcon;
  final Function(String?) onChanged;
  final GlobalKey<FormState> formKey;

  const SignUpStepTwoFieldWidget(this.label, {super.key, this.suffixIcon, required this.hint, required this.isTaped, required this.formKey, required this.initValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextFormFieldWithTitleWidget(
      label,
      hintText: hint,
      suffixIcon: suffixIcon,
      keyboardType: TextInputType.text,
      initValue: initValue.isEmpty ? null : initValue,
      onChanged: (value) {
        onChanged(value);
        if (isTaped) formKey.currentState?.validate();
      },
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "$label is required";
        } else if (value.length < 3) {
          return "$label must be at least 2 characters";
        } else if (value.length > 50) {
          return "$label must not exceed 50 characters";
        } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
          return "$label must contain letters only";
        }
        return null;
      },
    );
  }
}
