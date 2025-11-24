// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:gradia/core/Router/route_string.dart';

import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class BottomProfile extends StatelessWidget {
  const BottomProfile({Key? key, required this.text, required this.icon})
    : super(key: key);
  final String text;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Container(
        height: 35,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [ColorsManager.primary, ColorsManager.secondary],
            begin: Alignment.topCenter,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(60),
        ),
        child: ElevatedButton(
          onPressed: () {
            context.pushNamed(StringRoute.profilEdit);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
          ),
          child: Row(
            children: [
              SvgPicture.asset(icon),
              6.margin,
              Text(
                text,
                style: TextStyles.font10regular.copyWith(
                  color: ColorsManager.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
