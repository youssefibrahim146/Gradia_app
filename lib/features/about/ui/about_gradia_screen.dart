import "package:easy_localization/easy_localization.dart";
import "package:flutter/material.dart";
import "package:flutter_numkit/flutter_numkit.dart";
import "package:gradia/core/shared/widgets/default_app_bar.dart";
import "package:gradia/core/theming/text_styles.dart";
import "package:gradia/core/utils/extensions/context_extension.dart";
import "package:gradia/features/about/ui/widgets/simple_about.dart";

class AboutGradiaScreen extends StatelessWidget {
  const AboutGradiaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultAppBar(),
              25.verticalGap,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("aboutGradia".tr(), style: TextStyles.font16Bold.copyWith(color: context.mainOrange)),
                  16.verticalGap,
                  Text(maxLines: 1, "welcomeToGradiaYourUltimateUniversityCompanion".tr(), style: TextStyles.font14Bold.copyWith(color: context.whiteSecondary)),
                  2.verticalGap,
                  Text(
                    "gradiaIsASmartStudentFirstPlatformDesignedToMakeUniversityLifeEasierMoreConnected&MoreProductiveForStudentsAcrossEgyptWhetherYouAreAtGradiaBringsEverythingYouNeedIntoOneSeamlessExperience"
                        .tr(),
                    style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                  ),
                  8.verticalGap,
                  Text("ourMission".tr(), style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary)),
                  2.verticalGap,
                  Text(
                    "toEmpowerUniversityStudentsByCentralizingAccessToAcademicMaterialsCollaborationTools&PersonalizedResourcesThatSupportTheirAcademicSuccess&PersonalGrowth".tr(),
                    style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                  ),
                  8.verticalGap,
                  Text("whatCanYouDoWithGradia".tr(), style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary)),
                  2.verticalGap,
                  Text("accessLearningMaterials".tr(), style: TextStyles.font14Regular.copyWith(color: context.whiteSecondary)),
                  AboutSubSectionWidget(text: "getInstantAccessToCourseFilesLectureNotesVideoRecordings&PreviousExamsTailoredToYourUniversityFacultyLevel&Group.".tr()),
                  Text("watchEducationalVideos".tr(), style: TextStyles.font14Regular.copyWith(color: context.whiteSecondary)),
                  AboutSubSectionWidget(text: "exploreALibraryOfVideoLecturesTutorials&StudentSharedContentToBoostYourUnderstandingAnytimeAnywhere".tr()),
                  Text("connectWithStudentsLikeYou".tr(), style: TextStyles.font14Regular.copyWith(color: context.whiteSecondary)),
                  AboutSubSectionWidget(text: "joinGroupsBasedOnYourCourseFacultyOrLevelShareResourcesAskQuestions&HelpEachOtherGrow".tr()),
                  Text("stayOrganized".tr(), style: TextStyles.font14Regular.copyWith(color: context.whiteSecondary)),
                  AboutSubSectionWidget(text: "keepTrackOfYourClassScheduleAssignmentDeadlines&ExamsAllInOnePlace".tr()),
                  Text("getRealTimeUpdates".tr(), style: TextStyles.font14Regular.copyWith(color: context.whiteSecondary)),
                  AboutSubSectionWidget(text: "receiveAnnouncementsGradeReleasesRemindersUniversityNewsAsTheyHappen".tr()),
                  Text("exploreStudentServices".tr(), style: TextStyles.font14Regular.copyWith(color: context.whiteSecondary)),
                  AboutSubSectionWidget(text: "fromCareerTipsToStudentAffairsUpdatesGradiaLinksYouToWhatMattersBeyondTheClassroom".tr()),
                  8.verticalGap,
                  Text("whyGradia".tr(), style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary)),
                  2.verticalGap,
                  Text("supportsAllUniversities".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                  Text("builtForEgyptianStudents".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                  Text("cleanSimple&ModernInterface".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                  Text("alwaysImprovingBasedOnStudentFeedback".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                  8.verticalGap,
                  Text("ourVision".tr(), style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary)),
                  2.verticalGap,
                  Text(
                    "toBecomeTheLeadingEducationalAndSocialHubForUniversityStudentsAcrossTheMENARegionHelpingStudentsConnectLearn&Thrive".tr(),
                    style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                  ),
                  16.verticalGap,
                  Text("wantToLearnMoreOrShareFeedback".tr(), style: TextStyles.font14Regular.copyWith(color: context.whiteSecondary)),
                  2.verticalGap,
                  Text("${"contactUsAt".tr()}support@Gradia.app", style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
