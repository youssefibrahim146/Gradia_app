import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/widgets/text_form_field_with_title_widget.dart';

class AuthEmailFieldWidget extends StatelessWidget {
  final bool isTaped;
  final String initValue;
  final Function(String?) onChanged;
  final GlobalKey<FormState> formKey;

  const AuthEmailFieldWidget({super.key, required this.isTaped, required this.formKey, required this.initValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextFormFieldWithTitleWidget(
      AppStrings.email,
      hintText: "example@gmail.com",
      keyboardType: TextInputType.emailAddress,
      width: 80.percentOf(context.screenWidth),
      initValue: initValue.isEmpty ? null : initValue,
      onChanged: (value) {
        onChanged(value);
        if (isTaped) formKey.currentState?.validate();
      },
      validator: (value) {
        if (value == null || value.isEmpty) return "Email is required";
        if (value.length > 254) return "Email must not exceed 254 characters";
        if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) return "Please enter a valid email address";
        return null;
      },
    );
  }
}
