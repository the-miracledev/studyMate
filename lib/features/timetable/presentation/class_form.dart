import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:studymate/app/app_icons.dart';
import 'package:studymate/features/courses/courses_provider.dart';

class ClassForm extends ConsumerStatefulWidget {
  const ClassForm({super.key});

  @override
  ConsumerState<ClassForm> createState() => _ClassFormState();
}

class _ClassFormState extends ConsumerState<ClassForm> {
  final _formKey = GlobalKey<FormState>();
  int? _selectedCourseId;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final courses = ref.watch(coursesProvider);

    return Container(
      padding: EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            courses.when(data: (courses) {
              return DropdownButtonFormField<int>(
                  initialValue: _selectedCourseId,
                  dropdownColor: color.surface,
                  borderRadius: BorderRadius.circular(16),
                  elevation: 3,
                  menuMaxHeight: 280,
                  icon: AppIcons.icon(
                    AppIcons.arrow
                  ),
                  decoration: InputDecoration(hintText: "Select Course"),
                  items: courses.map((course) {
                    return DropdownMenuItem<int>(
                      value: course.id,
                      child: Text('${course.courseCode} - ${course.courseTitle}'),
                    );
                  }).toList(),
                  validator: (value) => value == null ? "Please select a course" : null,
                  onChanged: (value) {
                    setState(() {
                      _selectedCourseId = value;
                    });
                  });
            }, error:(err , stack) => Text('Error loading courses: $err') , loading: () => SizedBox( height:  20, child: CircularProgressIndicator(),)),
          ],
        ),
      ),
    );
  }
}
