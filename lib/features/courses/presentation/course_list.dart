import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:studymate/data/app_database.dart';
import 'package:studymate/features/courses/presentation/add_course_sheet.dart';

import '../../../data/database_provider.dart';
import '../courses_provider.dart';

class CourseList extends ConsumerWidget {
  const CourseList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final color = theme.colorScheme;

    final coursesList = ref.watch(coursesProvider);

    return coursesList.when(
      data: (courses) {
        if (courses.isEmpty) {
          return Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'No courses added yet',
              style: TextStyle(color: color.surfaceDim, fontSize: 11),
            ),
          );
        }
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: courses.length,
          itemBuilder: (context, index) {
            final course = courses[index];
            final courseCode = course.courseCode.toUpperCase();
            final courseTitle = course.courseTitle;
            return GestureDetector(
              onTap:  () {
              showModalBottomSheet(
                context: context,
                builder: (context) => AddCourseSheet(
                  courseToEdit: course,
                  onDelete: () async {
                    await ref.read(databaseProvider).deleteCourse(course.id);
                  },
                  onAdd: (newCourseCode, newCourseTitle) async {
                    try{
                      await ref.read(databaseProvider).updateCourse(
                          CoursesCompanion(
                            id:  Value(course.id),
                            courseCode: Value(newCourseCode.trim().toUpperCase()),
                            courseTitle: Value(newCourseTitle.trim()),
                          )
                      );
                    }
                    catch (e) {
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
              child: Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: color.outline, width: .5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  spacing: 10,
                  children: [
                       Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: color.primaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          courseCode,
                          style: TextStyle(
                            color: color.primary,
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    Text(
                      courseTitle,
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      error: (err, stack) => Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          "Error loading courses: $err",
          style: TextStyle(color: color.error),
        ),
      ),
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
