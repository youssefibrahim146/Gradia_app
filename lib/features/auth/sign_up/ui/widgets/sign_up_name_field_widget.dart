import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/text_form_field_with_title_widget.dart';
import 'package:gradia/core/utils/constants/app_validators.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class SignUpNameFieldWidget extends StatelessWidget {
  final String hint;
  final String label;
  final bool isArabic;
  final String initValue;
  final Function(String?) onChanged;

  const SignUpNameFieldWidget(this.label, {super.key, required this.hint, this.isArabic = false, required this.initValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: context.locale.languageCode == "ar" ? TextDirection.rtl : (isArabic ? TextDirection.rtl : TextDirection.ltr),
      child: TextFormFieldWithTitleWidget(
        label,
        hintText: hint,
        onChanged: onChanged,
        keyboardType: TextInputType.name,
        width: 40.percentOf(context.screenWidth) - 4,
        initValue: initValue.isEmpty ? null : initValue,
        validator: (value) => AppValidators.name(value, label: label, isArabic: isArabic),
      ),
    );
  }
}
