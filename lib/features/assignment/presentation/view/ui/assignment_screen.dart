import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

import 'package:gradia/features/assignment/presentation/view/widgets/Collapsed_assignment_card.dart';
import 'package:gradia/features/assignment/presentation/view/widgets/assignment_card.dart';
import 'package:gradia/features/assignment/presentation/view/widgets/header_assinment_widget.dart';

class AssignmentScreen extends StatelessWidget {
  const AssignmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            16.margin,
            const HeaderAssignmentWidget(),
            16.margin,

            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                AppStrings.myCourses,
                style: TextStyles.font15semiBold.copyWith(
                  color: ColorsManager.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            16.margin,

            AssignmentCard(
              courseCode: 'M269',
              courseTitle: 'Data Structure',
              files: const [
                FileItem('Algorithms samples.pdf', FileType.pdf),
                FileItem('Intro to DS.pdf', FileType.doc),
                FileItem('Algorithms samples.pdf', FileType.pdf),
                FileItem('Algorithms samples.pdf', FileType.pdf),
              ],
              tags: const ['Algorithms', 'Algorithms', 'Algorithms'],
            ),

            18.margin,

            CollapsedAssignmentCard(code: 'TT284', title: 'Web Technologies'),

            16.margin,

            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 4),
                width: 235,
                height: 1,
                decoration: BoxDecoration(color: ColorsManager.primary),
              ),
            ),

            16.margin,

            CollapsedAssignmentCard(code: 'TM240', title: 'Computer Graphical'),

            8.margin,

            Align(
              alignment: Alignment.bottomRight,
              child: SvgPicture.asset(AssetManager.helpCenter),
            ),

            16.margin,
          ],
        ),
      ),
    );
  }
}
