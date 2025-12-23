import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/widgets/text_form_field_with_title_widget.dart';

class SignUpNameFieldWidget extends StatelessWidget {
  final String hint;
  final String label;
  final bool isTaped;
  final bool isArabic;
  final String initValue;
  final Function(String?) onChanged;
  final GlobalKey<FormState> formKey;

  const SignUpNameFieldWidget(this.label, {super.key, required this.hint, this.isArabic = false, required this.isTaped, required this.formKey, required this.initValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: TextFormFieldWithTitleWidget(
        label,
        hintText: hint,
        keyboardType: TextInputType.name,
        width: 40.percentOf(context.screenWidth) - 4,
        initValue: initValue.isEmpty ? null : initValue,
        onChanged: (value) {
          onChanged(value);
          if (isTaped) formKey.currentState?.validate();
        },
        validator: (value) {
          final regex = isArabic ? RegExp(r'^[\u0600-\u06FF ]+$') : RegExp(r'^[a-zA-Z]+$');
          if (value == null || value.trim().isEmpty) return "$label is required";
          if (value.length < 2) return "$label must be at least 2 characters";
          if (value.length > 50) return "$label must not exceed 50 characters";
          if (!regex.hasMatch(value)) return "$label contains invalid characters";
          return null;
        },
      ),
    );
  }
}
