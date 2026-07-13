import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/formatters.dart';

/// App-wide light/dark theme mode. Defaults to the system setting.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.light;

  void toggle() => state =
      state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

  void set(ThemeMode mode) => state = mode;

  bool get isDark => state == ThemeMode.dark;
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

/// The month currently selected in the dashboard / billing filters, always
/// normalised to the first of the month.
class SelectedMonthNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => DateUtilsX.currentMonth();

  void set(DateTime month) => state = DateUtilsX.firstOfMonth(month);

  void next() => state = DateTime(state.year, state.month + 1);

  void previous() => state = DateTime(state.year, state.month - 1);
}

final selectedMonthProvider =
    NotifierProvider<SelectedMonthNotifier, DateTime>(SelectedMonthNotifier.new);
