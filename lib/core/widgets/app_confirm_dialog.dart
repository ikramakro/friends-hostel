import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

import '../../app/theme/app_colors.dart';

/// Shows a confirmation dialog and resolves to `true` only when confirmed.
/// Used to guard every destructive / irreversible action.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Confirm',
  String cancelLabel = 'Cancel',
  bool destructive = false,
}) async {
  final result = await fluent.showDialog<bool>(
    context: context,
    builder: (context) => fluent.ContentDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        fluent.Button(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        fluent.FilledButton(
          style: destructive
              ? fluent.ButtonStyle(
                  backgroundColor:
                      fluent.WidgetStatePropertyAll(AppColors.danger),
                )
              : null,
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}
