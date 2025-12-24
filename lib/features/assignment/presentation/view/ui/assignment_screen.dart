import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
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
            16.verticalGap,
            const HeaderAssignmentWidget(),
            16.verticalGap,

            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                AppStrings.myCourses,
                style: TextStyles.font14SemiBold.copyWith(color: ColorsManager.black, fontWeight: FontWeight.bold),
              ),
            ),

            16.verticalGap,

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

            18.verticalGap,

            CollapsedAssignmentCard(code: 'TT284', title: 'Web Technologies'),

            16.verticalGap,

            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 4),
                width: 235,
                height: 1,
                decoration: BoxDecoration(color: ColorsManager.primary),
              ),
            ),

            16.verticalGap,

            CollapsedAssignmentCard(code: 'TM240', title: 'Computer Graphical'),

            8.verticalGap,

            Align(alignment: Alignment.bottomRight, child: SvgPicture.asset(AppAssets.helpCenter)),

            16.verticalGap,
          ],
        ),
      ),
    );
  }
}
