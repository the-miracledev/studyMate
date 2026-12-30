import 'package:flutter/material.dart';
import 'package:studymate/app/app_colors.dart';
import 'package:studymate/app/app_icons.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.prefixIcon,
    this.suffixIcon,
    this.iconColor,
    this.labelColor,
    this.background,
    this.borderColor,
  });

  final String label;
  final VoidCallback onTap;
  final String? prefixIcon;
  final String? suffixIcon;
  final Color? iconColor;
  final Color? labelColor;
  final Color? background;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: Material(
        color: background ?? Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: BorderSide(
            color: borderColor ?? Theme.of(context).colorScheme.outline,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (prefixIcon != null && prefixIcon!.isNotEmpty) ...[
                  AppIcons.icon(
                    prefixIcon!,
                    size: 14,
                    color: iconColor ?? AppColors.primary,
                  ),
                  const SizedBox(width: 10),
                ],
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: labelColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (suffixIcon != null && suffixIcon!.isNotEmpty) ...[
                  const SizedBox(width: 10),
                  AppIcons.icon(
                    suffixIcon!,
                    size: 14,
                    color: iconColor ?? AppColors.primary,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
