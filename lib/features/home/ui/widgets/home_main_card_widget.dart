import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class HomeMainCardWidget extends StatelessWidget {
  final double? width;
  final String title, image, route;

  const HomeMainCardWidget({this.width, required this.title, required this.image, required this.route, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.toNamed(route),
      child: Container(
        width: width,
        padding: 16.allEdgeInsets,
        decoration: BoxDecoration(
          color: context.secondaryWhite,
          borderRadius: 25.allBorderRadius,
          border: Border.all(color: context.mainOrange),
          boxShadow: [BoxShadow(color: context.mainOrange.withAlpha(100), blurRadius: 12, offset: Offset(0, 4))],
        ),
        child: Column(
          children: [
            Image.asset(image, width: 50, height: 50),
            16.verticalGap,
            Text(title, style: TextStyles.font14Bold.copyWith(color: context.whiteSecondary)),
          ],
        ),
      ),
    );
  }
}
