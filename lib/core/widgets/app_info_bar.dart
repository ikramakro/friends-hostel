import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

/// Helpers to surface transient success / error feedback via Fluent info bars.
class AppInfo {
  AppInfo._();

  static void success(BuildContext context, String message, {String? title}) {
    _show(context, title ?? 'Success', message, fluent.InfoBarSeverity.success);
  }

  static void error(BuildContext context, String message, {String? title}) {
    _show(context, title ?? 'Error', message, fluent.InfoBarSeverity.error);
  }

  static void warning(BuildContext context, String message, {String? title}) {
    _show(context, title ?? 'Warning', message, fluent.InfoBarSeverity.warning);
  }

  static void info(BuildContext context, String message, {String? title}) {
    _show(context, title ?? 'Info', message, fluent.InfoBarSeverity.info);
  }

  static void _show(
    BuildContext context,
    String title,
    String message,
    fluent.InfoBarSeverity severity,
  ) {
    fluent.displayInfoBar(
      context,
      duration: const Duration(seconds: 4),
      builder: (context, close) => fluent.InfoBar(
        title: Text(title),
        content: Text(message),
        severity: severity,
        isLong: message.length > 60,
        action: fluent.IconButton(
          icon: const Icon(fluent.FluentIcons.clear),
          onPressed: close,
        ),
      ),
    );
  }
}
