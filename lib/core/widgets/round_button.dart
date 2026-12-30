import 'package:flutter/material.dart';

import '../../app/app_icons.dart';

class RoundButton extends StatelessWidget {
  const RoundButton({super.key, required this.iconPath, required this.iconColor, required this.onTap});

  final String iconPath;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
     final theme = Theme.of(context);
     final color = theme.colorScheme;

    return Container(
      height: 38,
      width: 38,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color.outline, width: 1)
      ),
      child: Material(
        color: color.surface,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          highlightColor: iconColor.withValues(alpha: .05),
          splashColor: iconColor.withValues(alpha: .2),
          child: Center(child: AppIcons.icon(iconPath, color: iconColor, size: 16,))
        ),
      ),
    );
  }
}
