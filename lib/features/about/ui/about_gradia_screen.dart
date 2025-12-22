import 'package:flutter/material.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/header_gradia_app.dart';
import 'package:gradia/features/about/ui/widgets/about_widget.dart';
import 'package:gradia/features/about/ui/widgets/simple_about.dart';

class AboutGradiaScreen extends StatelessWidget {
  const AboutGradiaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(left: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              6.margin,
              const HeaderGradiaApp(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      'About Gradia App',
                      style: TextStyles.font16Bold.copyWith(
                        color: ColorsManager.primary,
                      ),
                    ),
                  ),
                  12.margin,
                  Text(
                    maxLines: 1,
                    'Welcome to Gradia, Your Ultimate University Companion.',
                    style: TextStyles.font12Bold.copyWith(
                      color: ColorsManager.secondary,
                    ),
                  ),

                  10.margin,

                  Text(
                    'Gradia is a smart, student-first platform designed to make university life easier, more connected, and more productive for students across Egypt. Whether you\'re at Gradia brings everything you need into one seamless experience.',
                    style: TextStyles.font12regular.copyWith(
                      color: ColorsManager.secondary,
                    ),
                  ),

                  16.margin,

                  _sectionTitle('Our Mission'),
                  6.margin,
                  Text(
                    'To empower university students by centralizing access to academic materials, collaboration tools, and personalized resources that support their academic success and personal growth.',
                    style: TextStyles.font12regular.copyWith(
                      color: ColorsManager.secondary,
                    ),
                  ),

                  18.margin,
                  _sectionTitle('What Can You Do with Gradia ?'),
                  10.margin,

                  AboutWidget(
                    icon: Icons.menu_book,
                    title: 'Access Learning Materials',
                    description:
                        'Get instant access to course files, lecture notes, video recordings, and previous exams – tailored to your university, faculty, level, and group.',
                  ),

                  AboutWidget(
                    icon: Icons.play_circle_outline,
                    title: 'Watch Educational Videos',
                    description:
                        'Explore a library of video lectures, tutorials, and student-shared content to boost your understanding anytime, anywhere.',
                  ),

                  AboutWidget(
                    icon: Icons.people_outline,
                    title: 'Connect with Students Like You',
                    description:
                        'Join groups based on your course, faculty, or level. Share resources, ask questions, and help each other grow.',
                  ),

                  AboutWidget(
                    icon: Icons.checklist,
                    title: 'Stay Organized',
                    description:
                        'Keep track of your class schedule, assignment deadlines, and exams – all in one place.',
                  ),

                  AboutWidget(
                    icon: Icons.notifications_active_outlined,
                    title: 'Get Real-Time Updates',
                    description:
                        'Receive announcements, grade releases, reminders, and university news as they happen.',
                  ),

                  AboutWidget(
                    icon: Icons.school_outlined,
                    title: 'Explore Student Services',
                    description:
                        'From career tips to student affairs updates, Gradia links you to what matters beyond the classroom.',
                  ),

                  18.margin,

                  _sectionTitle('Why Gradia?'),
                  6.margin,

                  SimpleAbout(text: 'Built for Egyptian Students'),
                  SimpleAbout(text: 'Supports All Universities'),
                  SimpleAbout(text: 'Clean, Simple, and Modern Interface'),
                  SimpleAbout(
                    text: 'Always Improving Based on Student Feedback',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyles.font12regular.copyWith(color: ColorsManager.secondary),
    );
  }
}
