import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class SettingSectionWidget extends StatelessWidget {
  final List<Widget> children;

  const SettingSectionWidget({required this.children, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: 16.allEdgeInsets,
      decoration: BoxDecoration(color: context.transparent.withAlpha(25), borderRadius: 25.allBorderRadius),
      child: Column(children: children),
    );
  }
}
