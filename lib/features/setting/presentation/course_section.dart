import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:studymate/core/widgets/app_button.dart';
import 'package:studymate/data/app_database.dart';
import 'package:studymate/data/database_provider.dart';
import 'package:studymate/features/courses/courses_provider.dart';
import 'package:studymate/features/courses/presentation/add_course_sheet.dart';
import 'package:studymate/features/courses/presentation/course_list.dart';

import '../../../app/app_icons.dart';

class CourseSection extends ConsumerWidget {
  const CourseSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final color = theme.colorScheme;


    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.outline, width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Your Courses",
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
              AppButton(
                label: "Add Course",
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => AddCourseSheet(
                      onAdd: (courseCode, courseTitle) async {
                        try{
                          await ref
                              .read(databaseProvider)
                              .addCourse(
                            CoursesCompanion.insert(
                              courseCode: courseCode.trim().toUpperCase(),
                              courseTitle: courseTitle.trim(),
                            ),
                          );
                        } catch(e) {
                          if(context.mounted){
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Course code already exists'))
                            );
                          }
                        }
                      },
                    ),
                  );
                },
                prefixIcon: AppIcons.plus,
                iconColor: color.primary,
                labelColor: color.primary,
              ),
            ],
          ),
          CourseList(),
        ],
      ),
    );
  }
}
