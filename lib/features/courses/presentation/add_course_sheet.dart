import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:studymate/app/app_icons.dart';
import 'package:studymate/core/widgets/app_button.dart';
import 'package:studymate/core/widgets/round_button.dart';

import '../../../app/app_colors.dart';

typedef AddCourseCallback = void Function(
  String courseCode,
  String courseTitle,
);

class AddCourseSheet extends StatefulWidget {
  const AddCourseSheet({super.key, required this.onAdd});

  final AddCourseCallback onAdd;

  @override
  State<AddCourseSheet> createState() => _AddCourseSheetState();
}

class _AddCourseSheetState extends State<AddCourseSheet> {
  final _formKey = GlobalKey<FormState>();
  final _courseCodeController = TextEditingController();
  final _courseTitleController = TextEditingController();

  @override
  void dispose() {
    _courseTitleController.dispose();
    _courseCodeController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onAdd(
        _courseCodeController.text.trim(),
        _courseTitleController.text.trim(),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Add Course',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                ),
                RoundButton(
                  iconPath: AppIcons.close,
                  iconColor: AppColors.primary,
                  onTap: () {
                    context.pop();
                  },
                ),
              ],
            ),
            Text(
              'Use this course in your timetable, assignments, and focus timer.',
              style: TextStyle(fontSize: 12, color: color.surfaceDim),
            ),

            SizedBox(height: 20),
            Text(
              "Course Code",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 5),
            TextFormField(
              controller: _courseCodeController,
              decoration: InputDecoration(hintText: "e.g. CSC 213"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a course code';
                }
                return null;
              },
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.characters,
            ),

            SizedBox(height: 20),
            Text(
              "Course Title",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 5),
            TextFormField(
              controller: _courseTitleController,
              decoration: InputDecoration(hintText: "e.g. Data Structure"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a course tittle';
                }
                return null;
              },
              textInputAction: TextInputAction.done,
              textCapitalization: TextCapitalization.characters,

            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AppButton(label: "Add Course", onTap: (){ _submit();}, background: color.primary,)
              ],
            )
          ],
        ),
      ),
    );
  }
}
