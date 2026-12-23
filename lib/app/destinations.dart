import 'package:flutter/material.dart';

class Destination {
  const Destination({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

const destinations = [
  Destination(icon: Icons.home, label: 'Home'),
  Destination(icon: Icons.calendar_today_outlined, label: 'Timetable'),
  Destination(icon: Icons.assignment_outlined, label: 'Assignment'),
  Destination(icon: Icons.timer_outlined, label: 'Timer'),
];
