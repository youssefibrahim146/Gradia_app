import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/utils/constants/app_validators.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/shared/widgets/text_form_field_with_title_widget.dart';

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
        validator: (value) => AppValidators.name(value, label: label, isArabic: isArabic),
        onChanged: (value) {
          onChanged(value);
          if (isTaped) formKey.currentState?.validate();
        },
      ),
    );
  }
}
