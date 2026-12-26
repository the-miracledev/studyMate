import 'package:flutter/material.dart';

import '../../../services/reminder_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Home Screen"),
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
    );
  }
}
