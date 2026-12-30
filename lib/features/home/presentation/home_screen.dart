import 'package:flutter/material.dart';
import 'package:studymate/app/app.dart';
import 'package:studymate/app/app_colors.dart';
import 'package:studymate/app/app_icons.dart';
import 'package:studymate/core/widgets/actions_bar.dart';
import 'package:studymate/core/widgets/round_button.dart';

import '../../../services/reminder_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              ActionsBar(),
              Text("Home Screen", style: TextStyle(color:  AppColors.lightAccent),),
              RoundButton(iconPath: AppIcons.left, iconColor: AppColors.primary, onTap: (){},)
              // FilledButton(
              //   onPressed: () async {
              //     await ReminderService.instance.requestPermission();
              //
              //     ReminderService.instance.showNotification(
              //     id: 1,
              //     title: "Study Reminder",
              //     body: "It's time to study!",
              //   ); },
              //   child: Text("Show Notification"),
              // ),
              // FilledButton(
              //   onPressed: () async {
              //     await ReminderService.instance.requestPermission();
              //
              //     ReminderService.instance.scheduleNotification(
              //       id: 2,
              //       title: "Study Reminder",
              //       body: "It's time to study!",
              //       scheduledDate: DateTime.now().add(Duration(seconds: 5)),
              //     ); },
              //   child: Text("Show Notification"),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
