import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/widgets/text_form_field_with_title_widget.dart';

class AuthPasswordFieldWidget extends StatelessWidget {
  final String label;
  final bool isTaped;
  final String initValue;
  final Function(String?) onChanged;
  final GlobalKey<FormState> formKey;
  final Function(String?)? confirmCondition;

  const AuthPasswordFieldWidget(this.label, {super.key, required this.isTaped, required this.formKey, required this.initValue, required this.onChanged, this.confirmCondition});

  @override
  Widget build(BuildContext context) {
    return TextFormFieldWithTitleWidget(
      label,
      obscureText: true,
      hintText: "********",
      width: 80.percentOf(context.screenWidth),
      keyboardType: TextInputType.visiblePassword,
      initValue: initValue.isEmpty ? null : initValue,
      onChanged: (value) {
        onChanged(value);
        if (isTaped) formKey.currentState?.validate();
      },
      validator: (value) {
        if (value == null || value.isEmpty) return "$label is required";
        if (value.length < 8) return "$label must be at least 8 characters";
        if (value.length > 24) return "$label must not exceed 24 characters";
        if (!RegExp(r'[0-9]').hasMatch(value)) return "$label must contain at least one number";
        if (!RegExp(r'[A-Z]').hasMatch(value)) return "$label must contain at least one uppercase letter";
        if (!RegExp(r'[a-z]').hasMatch(value)) return "$label must contain at least one lowercase letter";
        if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) return "$label must contain at least one special character";
        if (confirmCondition != null && confirmCondition!(value)) return "Confirm password not match";
        return null;
      },
    );
  }
}
