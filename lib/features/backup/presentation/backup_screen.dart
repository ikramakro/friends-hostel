import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/services/backup_service.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  bool _busy = false;

  BackupService get _service => ref.read(backupServiceProvider);

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _createBackup() => _run(() async {
        final record = await _service.createBackup();
        if (mounted) {
          AppInfo.success(context, 'Backup created: ${record.fileName}');
        }
      });

  Future<void> _export() => _run(() async {
        final path = await _service.exportDatabase();
        if (mounted) {
          if (path == null) {
            AppInfo.info(context, 'Export cancelled.');
          } else {
            AppInfo.success(context, 'Database exported to $path');
          }
        }
      });

  Future<void> _restore() async {
    final ok = await showConfirmDialog(
      context,
      title: 'Restore Database',
      message:
          'Restoring will replace ALL current data with the selected backup. '
          'A safety backup of the current data is taken first. Continue?',
      confirmLabel: 'Choose File & Restore',
      destructive: true,
    );
    if (!ok) return;
    await _run(() async {
      final name = await _service.restoreFromFile();
      if (mounted) {
        if (name == null) {
          AppInfo.info(context, 'Restore cancelled.');
        } else {
          AppInfo.warning(
            context,
            'Restored from $name. Please restart the app to load the restored data.',
            title: 'Restart Required',
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final backupsAsync = ref.watch(backupsStreamProvider);
    final lastBackup =
        ref.watch(settingsStreamProvider).asData?.value?.lastBackupAt;

    return AppPage(
      title: 'Backup & Restore',
      subtitle: 'Protect your data with local backups',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Last backup',
                          style: fluent.FluentTheme.of(context)
                              .typography
                              .caption
                              ?.copyWith(color: AppColors.neutral)),
                      Text(
                        lastBackup == null
                            ? 'No backup created yet'
                            : Formatters.dateTime(lastBackup),
                        style: fluent.FluentTheme.of(context).typography.subtitle,
                      ),
                    ],
                  ),
                ),
                fluent.FilledButton(
                  onPressed: _busy ? null : _createBackup,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(fluent.FluentIcons.save),
                      SizedBox(width: 6),
                      Text('Create Backup'),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                fluent.Button(
                  onPressed: _busy ? null : _export,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(fluent.FluentIcons.download),
                      SizedBox(width: 6),
                      Text('Export…'),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                fluent.Button(
                  onPressed: _busy ? null : _restore,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(fluent.FluentIcons.upload),
                      SizedBox(width: 6),
                      Text('Restore…'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Backup History',
              style: fluent.FluentTheme.of(context).typography.subtitle),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: backupsAsync.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorState(error: e),
              data: (backups) {
                if (backups.isEmpty) {
                  return const AppEmptyState(
                    icon: fluent.FluentIcons.cloud_download,
                    title: 'No backups yet',
                    message: 'Create your first backup to see it listed here.',
                  );
                }
                return AppDataTable(
                  columns: const [
                    AppColumn('File', flex: 4),
                    AppColumn('Size', flex: 2, alignEnd: true),
                    AppColumn('Created', flex: 3),
                  ],
                  rowCount: backups.length,
                  cellsBuilder: (i) {
                    final b = backups[i];
                    return [
                      AppCell(b.fileName, bold: true),
                      Align(
                        alignment: Alignment.centerRight,
                        child: AppCell(_service.describeSize(b.sizeBytes)),
                      ),
                      AppCell(Formatters.dateTime(b.createdAt)),
                    ];
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
