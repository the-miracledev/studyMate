import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:studymate/app/app_icons.dart';
import 'package:studymate/core/widgets/round_button.dart';
import 'package:studymate/data/app_database.dart';
import 'package:studymate/features/setting/presentation/course_section.dart';

import '../../../app/app_colors.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 0,
              children: [
                RoundButton(
                  iconPath: AppIcons.left,
                  iconColor: AppColors.primary,
                  onTap: () {context.pop();},
                ),
                SizedBox(height: 20),
                Text(
                  "Make it yours",
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    height: .4,
                  ),
                ),
                Text(
                  "Settings",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)
                ),
                Text(
                  'Manage your courses, appearance, and planner preferences.',
                  style: TextStyle(fontSize: 12, color: color.surfaceDim),
                ),
                SizedBox(height: 20,),
                CourseSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
