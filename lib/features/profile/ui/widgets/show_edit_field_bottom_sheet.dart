import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

void showEditFieldBottomSheet({
  required BuildContext context,
  required String title,
  required String initialValue,
  required Function(String) onSave,
}) {
  final controller = TextEditingController(text: initialValue);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 20,
        left: 20,
        right: 20,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: TextStyles.font16Bold),
          16.verticalGap,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: TextFormField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                hintText: title,
              ),
            ),
          ),
          16.verticalGap,
          CustomButton(
            onValid: () {
              onSave(controller.text.trim());
              Navigator.pop(context);
            },
            title: AppStrings.save,
          ),

          16.verticalGap,
        ],
      ),
    ),
  );
}
