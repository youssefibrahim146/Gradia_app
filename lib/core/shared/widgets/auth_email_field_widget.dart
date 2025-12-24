import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/constants/app_validators.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/shared/widgets/text_form_field_with_title_widget.dart';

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
      validator: AppValidators.email,
      keyboardType: TextInputType.emailAddress,
      width: 80.percentOf(context.screenWidth),
      initValue: initValue.isEmpty ? null : initValue,
      onChanged: (value) {
        onChanged(value);
        if (isTaped) formKey.currentState?.validate();
      },
    );
  }
}
