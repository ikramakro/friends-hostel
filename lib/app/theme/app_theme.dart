import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart' as forui;

import 'app_colors.dart';

/// Builds the Fluent and Forui themes for both brightness modes.
///
/// Fluent drives the desktop shell (navigation, command bars, dialogs) while
/// Forui supplies the polished card/badge styling used inside content.
class AppTheme {
  AppTheme._();

  static fluent.FluentThemeData fluentLight() => fluent.FluentThemeData(
        brightness: Brightness.light,
        accentColor: AppColors.accent,
        fontFamily: 'Segoe UI',
        visualDensity: fluent.VisualDensity.standard,
        scaffoldBackgroundColor: AppColors.lightScaffold,
        cardColor: AppColors.lightCard,
      );

  static fluent.FluentThemeData fluentDark() => fluent.FluentThemeData(
        brightness: Brightness.dark,
        accentColor: AppColors.accent,
        fontFamily: 'Segoe UI',
        visualDensity: fluent.VisualDensity.standard,
        scaffoldBackgroundColor: AppColors.darkScaffold,
        cardColor: AppColors.darkCard,
      );

  // Forui desktop themes (slate palette pairs well with the teal accent).
  static forui.FThemeData foruiLight() => forui.FThemes.slate.light.desktop;

  static forui.FThemeData foruiDark() => forui.FThemes.slate.dark.desktop;
}
