import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

abstract class AppIcons {
  static const String book = 'assets/icons/book.svg';
  static const String home = 'assets/icons/home.svg';
  static const String calendar = 'assets/icons/calendar.svg';
  static const String list = 'assets/icons/list.svg';
  static const String timer = 'assets/icons/timer.svg';
  static const String bell = 'assets/icons/bell.svg';
  static const String settings = 'assets/icons/settings.svg';
  static const String plus = 'assets/icons/plus.svg';
  static const String arrow = 'assets/icons/arrow.svg';
  static const String right = 'assets/icons/right.svg';
  static const String left = 'assets/icons/left.svg';
  static const String clock = 'assets/icons/clock.svg';
  static const String pin = 'assets/icons/pin.svg';
  static const String play = 'assets/icons/play.svg';
  static const String pause = 'assets/icons/pause.svg';
  static const String check = 'assets/icons/check.svg';
  static const String close = 'assets/icons/close.svg';
  static const String chart = 'assets/icons/chart.svg';
  static const String spark = 'assets/icons/spark.svg';
  static const String offline = 'assets/icons/offline.svg';
  static const String moon = 'assets/icons/moon.svg';
  static const String edit = 'assets/icons/edit.svg';
  static const String reset = 'assets/icons/reset.svg';

  static Widget icon(
      String path, {
        double size = 24,
        Color? color,
      }) {
    return SvgPicture.asset(
      path,
      width: size,
      height: size,
      fit: BoxFit.contain,
      colorFilter: color != null
          ? ColorFilter.mode(color, BlendMode.srcIn)
          : null,
    );
  }
}