import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/services/bulk_import_service.dart';
import '../../../core/services/google_form_intake.dart';
import '../../../core/utils/system_file_opener.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Opens the Google Form student-intake flow. Returns true if students were imported.
Future<bool> showGoogleFormIntakeDialog(
  BuildContext context,
  WidgetRef ref,
) async {
  final imported = await fluent.showDialog<bool>(
    context: context,
    builder: (_) => const _GoogleFormIntakeDialog(),
  );
  return imported == true;
}

class _GoogleFormIntakeDialog extends ConsumerStatefulWidget {
  const _GoogleFormIntakeDialog();

  @override
  ConsumerState<_GoogleFormIntakeDialog> createState() =>
      _GoogleFormIntakeDialogState();
}

class _GoogleFormIntakeDialogState
    extends ConsumerState<_GoogleFormIntakeDialog> {
  final _sheetUrl = TextEditingController(
    text: GoogleFormIntake.publishedSheetUrl,
  );
  BulkParseResult? _parsed;
  String? _sourceLabel;
  bool _busy = false;

  BulkImportService get _service => ref.read(bulkImportServiceProvider);

  String get _hostelName {
    final settings = ref.watch(settingsStreamProvider).asData?.value;
    return settings?.hostelName ?? AppConstants.defaultHostelName;
  }

  @override
  void dispose() {
    _sheetUrl.dispose();
    super.dispose();
  }

  Future<void> _copy(String text, String label) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) AppInfo.success(context, '$label copied.');
  }

  Future<void> _open(String url) async {
    final error = await SystemFileOpener.openUri(url);
    if (error != null && mounted) AppInfo.error(context, error);
  }

  Future<void> _loadCsv(String csv, String label) async {
    setState(() => _busy = true);
    try {
      final parsed = _service.parse(BulkImportKind.students, csv);
      if (!mounted) return;
      setState(() {
        _parsed = parsed;
        _sourceLabel = label;
      });
      if (parsed.readyCount == 0 && parsed.issues.isNotEmpty) {
        AppInfo.warning(
          context,
          'No valid student rows in $label. Check the column titles.',
        );
      }
    } on ValidationException catch (e) {
      if (mounted) {
        setState(() => _parsed = null);
        AppInfo.error(context, e.message);
      }
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _pickCsv() async {
    setState(() => _busy = true);
    try {
      final result = await FilePicker.pickFiles(
        dialogTitle: 'Choose Google Form responses CSV',
        type: FileType.custom,
        allowedExtensions: const ['csv', 'txt'],
      );
      final path = result?.files.singleOrNull?.path;
      if (path == null) return;
      final text = await File(path).readAsString();
      await _loadCsv(text, p.basename(path));
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _fetchSheet() async {
    final url = _sheetUrl.text.trim();
    if (url.isEmpty) {
      AppInfo.warning(context, 'Paste a Google Sheets link first.');
      return;
    }
    setState(() => _busy = true);
    try {
      final csv = await GoogleFormIntake.fetchCsv(url);
      await _loadCsv(csv, 'Google Sheet');
    } on ValidationException catch (e) {
      if (mounted) AppInfo.error(context, e.message);
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    final parsed = _parsed;
    if (parsed == null || parsed.readyCount == 0) return;
    setState(() => _busy = true);
    try {
      final result = await _service.importParsed(
        parsed,
        options: const BulkImportOptions(
          createMissingRooms: true,
          matchExistingByContact: true,
        ),
      );
      if (!mounted) return;
      final parts = <String>[
        if (result.created > 0) '${result.created} new',
        if (result.updated > 0) '${result.updated} updated',
        if (result.skipped > 0) '${result.skipped} skipped',
        if (result.roomsCreated > 0) '${result.roomsCreated} room(s) created',
      ];
      AppInfo.success(
        context,
        parts.isEmpty
            ? 'No student rows to import.'
            : 'Imported students: ${parts.join(', ')}.',
      );
      Navigator.of(context).pop(true);
    } on ValidationException catch (e) {
      if (mounted) AppInfo.error(context, e.message);
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = fluent.FluentTheme.of(context);
    final hostelName = _hostelName;
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 680, maxHeight: 780),
      title: const Text('Collect students with Google Form'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Students fill a Google Form on their phone. You then pull those '
              'responses into this app. Re-importing the same mobile number updates '
              'the existing student instead of creating a duplicate.',
              style: theme.typography.body,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('1. Send this form to students', style: theme.typography.bodyStrong),
            const SizedBox(height: AppSpacing.sm),
            const Text(
              'This is your live registration form. Share the link with students. '
              'To import later you need the responses spreadsheet, not this form URL.',
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                fluent.FilledButton(
                  onPressed: _busy
                      ? null
                      : () => _open(GoogleFormIntake.publishedFormUrl),
                  child: const Text('Open student form'),
                ),
                fluent.Button(
                  onPressed: _busy
                      ? null
                      : () => _copy(
                            GoogleFormIntake.publishedFormUrl,
                            'Form link',
                          ),
                  child: const Text('Copy form link'),
                ),
                fluent.Button(
                  onPressed: _busy
                      ? null
                      : () => _copy(
                            GoogleFormIntake.questionsText,
                            'Question list',
                          ),
                  child: const Text('Copy questions'),
                ),
                fluent.Button(
                  onPressed: _busy
                      ? null
                      : () => _copy(
                            GoogleFormIntake.appsScript(
                              hostelName: hostelName,
                            ),
                            'Apps Script',
                          ),
                  child: const Text('Copy Apps Script'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              GoogleFormIntake.questions
                  .map((q) => '${q.required ? '* ' : ''}${q.title}')
                  .join('  ·  '),
              style: theme.typography.caption
                  ?.copyWith(color: AppColors.neutral),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('2. Import responses', style: theme.typography.bodyStrong),
            const SizedBox(height: AppSpacing.sm),
            const Text(
              'The responses spreadsheet is already filled in. Fetch it after '
              'new students submit, or download a CSV from Google Sheets.',
            ),
            const SizedBox(height: AppSpacing.md),
            fluent.TextBox(
              controller: _sheetUrl,
              enabled: !_busy,
              placeholder:
                  'https://docs.google.com/spreadsheets/d/...',
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                fluent.FilledButton(
                  onPressed: _busy ? null : _fetchSheet,
                  child: const Text('Fetch from Google Sheet'),
                ),
                fluent.Button(
                  onPressed: _busy
                      ? null
                      : () => _open(GoogleFormIntake.publishedSheetUrl),
                  child: const Text('Open spreadsheet'),
                ),
                fluent.Button(
                  onPressed: _busy ? null : _pickCsv,
                  child: const Text('Choose CSV file'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (_busy)
              const fluent.ProgressBar()
            else if (_parsed == null)
              const Text(
                'Rent and food fee stay at the hostel defaults. Room numbers '
                'like C-15 or Hall-A Room-2 are normalised automatically.',
                style: TextStyle(color: AppColors.neutral),
              )
            else ...[
              Text(
                '${_sourceLabel ?? 'Responses'} · ${_parsed!.readyCount} ready'
                '${_parsed!.issues.isEmpty ? '' : ', ${_parsed!.issues.length} row(s) with problems'}',
                style: theme.typography.bodyStrong,
              ),
              const SizedBox(height: AppSpacing.sm),
              for (final row in _parsed!.rows.take(8))
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    '${row['name']} · ${row['contact'] ?? 'no mobile'} · '
                    '${row['room_no'] ?? 'no room'}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              if (_parsed!.rows.length > 8)
                Text(
                  '+ ${_parsed!.rows.length - 8} more',
                  style: const TextStyle(color: AppColors.neutral),
                ),
              if (_parsed!.issues.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                for (final issue in _parsed!.issues.take(6))
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      'Row ${issue.row}: ${issue.message}',
                      style: const TextStyle(color: AppColors.danger),
                    ),
                  ),
              ],
            ],
          ],
        ),
      ),
      actions: [
        fluent.Button(
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: const Text('Close'),
        ),
        fluent.FilledButton(
          onPressed: (_busy || _parsed == null || _parsed!.readyCount == 0)
              ? null
              : _import,
          child: _busy
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: fluent.ProgressRing(strokeWidth: 2),
                )
              : Text(
                  _parsed == null
                      ? 'Import students'
                      : 'Import ${_parsed!.readyCount}',
                ),
        ),
      ],
    );
  }
}
