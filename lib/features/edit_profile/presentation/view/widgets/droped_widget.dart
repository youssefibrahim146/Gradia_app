// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:gradia/core/theming/colors.dart';

class DropedWidget extends StatelessWidget {
  const DropedWidget({Key? key, required this.child, this.width, this.height})
    : super(key: key);
  final Widget child;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.only(top: 12, bottom: 12, left: 8, right: 12),
        decoration: BoxDecoration(
          border: Border.all(color: ColorsManager.lightGray11),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(5),

            bottomLeft: Radius.circular(25),
            bottomRight: Radius.circular(5),
          ),
        ),
        child: child,
      ),
    );
  }
}
