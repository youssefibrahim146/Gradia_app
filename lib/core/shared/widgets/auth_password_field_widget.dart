import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/text_form_field_with_title_widget.dart';
import 'package:gradia/core/utils/constants/app_validators.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class AuthPasswordFieldWidget extends StatelessWidget {
  final String label;
  final String initValue;
  final Function(String?) onChanged;
  final Function(String?)? confirmCondition;

  const AuthPasswordFieldWidget(this.label, {super.key, required this.initValue, required this.onChanged, this.confirmCondition});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: label,
      child: Card(
        elevation: 0,
        color: context.transparent,
        child: TextFormFieldWithTitleWidget(
          label,
          obscureText: true,
          hintText: "********",
          onChanged: onChanged,
          width: 80.percentOf(context.screenWidth),
          keyboardType: TextInputType.visiblePassword,
          initValue: initValue.isEmpty ? null : initValue,
          validator: (value) => AppValidators.password(value, label: label, confirmCondition: confirmCondition),
        ),
      ),
    );
  }
}
