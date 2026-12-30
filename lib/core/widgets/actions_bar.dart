import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:studymate/app/app_icons.dart';
import 'package:studymate/core/widgets/round_button.dart';

class ActionsBar extends StatelessWidget {
  const ActionsBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        RoundButton(iconPath: AppIcons.bell, iconColor: colorScheme.primary, onTap: (){}),
        SizedBox(width: 10,),
        RoundButton(iconPath: AppIcons.settings, iconColor: colorScheme.primary, onTap: (){
          context.push('/setting');
        }),
      ],
    );
  }
}
