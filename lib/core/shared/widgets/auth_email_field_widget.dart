import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/text_form_field_with_title_widget.dart';
import 'package:gradia/core/utils/constants/app_validators.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class AuthEmailFieldWidget extends StatelessWidget {
  final String initValue;
  final Function(String?) onChanged;

  const AuthEmailFieldWidget({super.key, required this.initValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: "email",
      child: Card(
        elevation: 0,
        color: context.transparent,
        child: TextFormFieldWithTitleWidget(
          "email".tr(),
          onChanged: onChanged,
          hintText: "example@gmail.com",
          validator: AppValidators.email,
          keyboardType: TextInputType.emailAddress,
          width: 80.percentOf(context.screenWidth),
          initValue: initValue.isEmpty ? null : initValue,
        ),
      ),
    );
  }
}
