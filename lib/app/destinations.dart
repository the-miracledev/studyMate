import 'app_icons.dart';

class Destination {
  const Destination({required this.iconPath, required this.label});

  final String iconPath;
  final String label;
}

const destinations = [
  Destination(iconPath: AppIcons.home, label: 'Home'),
  Destination(iconPath: AppIcons.calendar, label: 'Timetable'),
  Destination(iconPath: AppIcons.list, label: 'Assignment'),
  Destination(iconPath: AppIcons.timer, label: 'Timer'),
];