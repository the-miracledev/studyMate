import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:studymate/app/app_icons.dart';
import 'package:studymate/core/widgets/app_button.dart';
import 'package:studymate/core/widgets/round_button.dart';

import '../../../app/app_colors.dart';
import '../../../data/app_database.dart';
import '../courses_provider.dart';

typedef AddCourseCallback = void Function(
  String courseCode,
  String courseTitle,
);


class AddCourseSheet extends ConsumerStatefulWidget {
  const AddCourseSheet({super.key, required this.onAdd, this.courseToEdit, this.onDelete});

  final AddCourseCallback onAdd;
  final Course? courseToEdit;
  final VoidCallback? onDelete;

  @override
  ConsumerState<AddCourseSheet> createState() => _AddCourseSheetState();
}

class _AddCourseSheetState extends ConsumerState<AddCourseSheet> {
  final _formKey = GlobalKey<FormState>();
  final _courseCodeController = TextEditingController();
  final _courseTitleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.courseToEdit != null) {
      _courseCodeController.text = widget.courseToEdit!.courseCode;
      _courseTitleController.text = widget.courseToEdit!.courseTitle;
    }
  }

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

    final existingCourses = ref.watch(coursesProvider).value ?? [];
    final existingCode = existingCourses
        .map((c) => c.courseCode.trim().toUpperCase())
        .toSet();

    final isEditing = widget.courseToEdit != null;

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
                  isEditing ? 'Edit Course' : 'Add Course',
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
              autofocus: true,
              decoration: InputDecoration(hintText: "e.g. CSC 213"),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a course code';
                }
                final code = value.trim().toUpperCase();
                final isOriginalCode =
                    widget.courseToEdit != null &&
                    code ==
                        widget.courseToEdit!.courseCode.trim().toUpperCase();

                if (existingCode.contains(code) && !isOriginalCode) {
                  return 'A course with this code already exists';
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
            SizedBox(height: 35),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: 10,
              children: [
                if (isEditing) ...[
                  AppButton(
                    label: 'Delete Course',
                    onTap: () {
                      context.pop();
                      widget.onDelete?.call();
                    },
                    labelColor: Colors.redAccent,
                    borderColor: color.outline,
                  ),
                ],
                AppButton(
                  label: isEditing ? 'Update Course' : "Add Course",
                  onTap: () {
                    _submit();
                  },
                  background: color.primary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
