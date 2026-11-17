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
        'Super admin — ${AppConstants.superAdminEmail} / ${AppConstants.superAdminPassword}.',
        'Add rooms and students from the sidebar when you are ready.',
      ],
    ),
    (
      'Typical Workflow',
      fluent.FluentIcons.bulleted_list,
      [
        'Add rooms, then add students from Students or from a room card / room details. The form fills that room and the next empty bed, and creates this month\'s bill. Open a student from a room and click Edit to change name, mobile, fees, and every other field.',
        'Generate extra student fees from the Fee module when needed.',
        'When a student says they will pay later, open Fee or the student profile and set a Promise date. Home shows overdue and due-today follow-ups. The date clears when the bill is paid.',
        'Record collections in Revenue — enter the S. No from the paper receipt book. Receipts print from there.',
        'Cancel a set from the room or student profile. The student leaves the room and appears under Students → Set Cancel.',
      ],
    ),
    (
      'Google Form intake',
      fluent.FluentIcons.questionnaire,
      [
        'Open Students or Config → Google Form to create the registration form.',
        'Copy the Apps Script, run it once in script.google.com, then send students the form link.',
        'Import responses from the linked Google Sheet (share as Viewer) or a downloaded CSV.',
        'The same mobile number updates that student — it does not create a duplicate.',
        'Education Type is MDCAT, FSC 1st, FSC 2nd, or University. University then asks for 1st–10th Sem.',
      ],
    ),
    (
      'Receipts & Reports',
      fluent.FluentIcons.print,
      [
        'Open a receipt and click Print to send it to the printer, or Open PDF to view it.',
        'Filter a report, then export it as PDF, Excel, or a long image. PDF and Excel include the full student, fee, and payment columns.',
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
