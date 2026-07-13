import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const _sections = <(String, IconData, List<String>)>[
    (
      'Getting Started',
      fluent.FluentIcons.info,
      [
        'The app works fully offline using a local database.',
        'Default admin login — username: admin, password: admin123.',
        'Sample data is seeded on first launch so every screen is usable.',
      ],
    ),
    (
      'Typical Workflow',
      fluent.FluentIcons.bulleted_list,
      [
        'Add rooms, then add students and assign beds.',
        'Generate monthly bills from the Billing module.',
        'Record payments — receipts are generated automatically.',
        'Track expenses to see net profit on the dashboard.',
      ],
    ),
    (
      'Receipts & Reports',
      fluent.FluentIcons.print,
      [
        'Open any receipt to preview, print or export as PDF.',
        'Reports can be exported to PDF or CSV and printed.',
      ],
    ),
    (
      'Backups',
      fluent.FluentIcons.cloud_download,
      [
        'Create a backup before generating bills or major changes.',
        'Restore replaces all data — a safety backup is taken first.',
        'Restart the app after restoring to load the data.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Help',
      subtitle: 'Guidance and shortcuts',
      scrollable: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (title, icon, items) in _sections) ...[
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: AppColors.brand),
                      const SizedBox(width: AppSpacing.sm),
                      Text(title,
                          style:
                              fluent.FluentTheme.of(context).typography.subtitle),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  for (final line in items)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 6, right: 8),
                            child: Icon(fluent.FluentIcons.circle_fill,
                                size: 6, color: AppColors.neutral),
                          ),
                          Expanded(child: Text(line)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
          Text(
            '${AppConstants.appName} · v${AppConstants.systemVersion}',
            style: const TextStyle(color: AppColors.neutral),
          ),
        ],
      ),
    );
  }
}
