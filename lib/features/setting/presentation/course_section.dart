import 'package:flutter/material.dart';
import 'package:studymate/core/widgets/app_button.dart';

class CourseSection extends StatelessWidget {
  const CourseSection({super.key});

  @override
  Widget build(BuildContext context) {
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
              Text("Courses" ,style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              AppButton(
                label: "Add Course",
                onTap: () {},
                prefixIcon: "assets/icons/plus.svg",
                iconColor: color.primary,
                labelColor: color.primary,
              ),
            ],
          ),

        ],
      ),
    );
  }
}
