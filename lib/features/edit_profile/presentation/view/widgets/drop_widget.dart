// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:gradia/core/theming/colors.dart';

class DropWidget extends StatelessWidget {
  const DropWidget({Key? key, required this.child}) : super(key: key);
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Container(
        padding: const EdgeInsets.only(top: 12, bottom: 12, left: 8, right: 12),
        decoration: BoxDecoration(
          border: Border.all(color: ColorsManager.lightGray11),
          borderRadius: BorderRadius.circular(5),
        ),
        child: child,
      ),
    );
  }
}
