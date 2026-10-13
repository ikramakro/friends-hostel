import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../../../core/services/bulk_import_service.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/system_file_opener.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Opens the bulk CSV upload flow. Returns true if rows were imported.
Future<bool> showBulkImportDialog(
  BuildContext context,
  WidgetRef ref, {
  BulkImportKind? kind,
}) async {
  final imported = await fluent.showDialog<bool>(
    context: context,
    builder: (_) => _BulkImportDialog(initialKind: kind),
  );
  return imported == true;
}

class _BulkImportDialog extends ConsumerStatefulWidget {
  const _BulkImportDialog({this.initialKind});
  final BulkImportKind? initialKind;

  @override
  ConsumerState<_BulkImportDialog> createState() => _BulkImportDialogState();
}

class _BulkImportDialogState extends ConsumerState<_BulkImportDialog> {
  late BulkImportKind? _kind = widget.initialKind;
  BulkParseResult? _parsed;
  String? _fileName;
  bool _busy = false;
  bool _createMissingRooms = true;
  bool _allowWithoutBill = true;
  bool _generateBills = false;

  BulkImportService get _service => ref.read(bulkImportServiceProvider);

  String _label(BulkImportKind kind) => switch (kind) {
        BulkImportKind.rooms => 'Rooms',
        BulkImportKind.students => 'Students',
        BulkImportKind.payments => 'Payments',
        BulkImportKind.expenses => 'Expenses',
      };

  String _hint(BulkImportKind kind) => switch (kind) {
        BulkImportKind.rooms =>
          'Columns: room_no (required), section, beds, notes.',
        BulkImportKind.students =>
          'Columns: name (required), student_id, father_name, contact, room_no, bed_no, monthly_rent, food_fee. Leave student_id blank to auto-number.',
        BulkImportKind.payments =>
          'Columns: amount (required) plus student_id or student_name, month, method.',
        BulkImportKind.expenses =>
          'Columns: category and amount (required), date, description, method.',
      };

  Future<void> _downloadTemplate() async {
    final kind = _kind;
    if (kind == null) return;
    final csv = _service.templateCsv(kind);
    final bytes = Uint8List.fromList(utf8.encode(csv));
    final fileName = _service.templateFileName(kind);
    try {
      var path = await FilePicker.saveFile(
        dialogTitle: 'Save ${_label(kind)} template',
        fileName: fileName,
        bytes: bytes,
        type: FileType.custom,
        allowedExtensions: const ['csv'],
      );
      if (path == null) return;
      if (!path.toLowerCase().endsWith('.csv')) path = '$path.csv';
      final out = File(path);
      await out.parent.create(recursive: true);
      await out.writeAsBytes(bytes, flush: true);
      await SystemFileOpener.open(out.path);
      if (mounted) {
        AppInfo.success(context, 'Template saved. Fill it in Excel, then save as CSV.');
      }
    } catch (_) {
      final dir = await getDownloadsDirectory() ??
          await getApplicationDocumentsDirectory();
      final out = File(p.join(dir.path, fileName));
      await out.writeAsBytes(bytes, flush: true);
      await SystemFileOpener.open(out.path);
      if (mounted) {
        AppInfo.success(context, 'Template saved to ${out.path}');
      }
    }
  }

  Future<void> _pickFile() async {
    final kind = _kind;
    if (kind == null) return;
    setState(() => _busy = true);
    try {
      final result = await FilePicker.pickFiles(
        dialogTitle: 'Choose a ${_label(kind)} CSV file',
        type: FileType.custom,
        allowedExtensions: const ['csv', 'txt', 'tsv'],
      );
      final path = result?.files.singleOrNull?.path;
      if (path == null) return;
      final text = await File(path).readAsString();
      final parsed = _service.parse(kind, text);
      if (!mounted) return;
      setState(() {
        _parsed = parsed;
        _fileName = p.basename(path);
      });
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

  Future<void> _import() async {
    final parsed = _parsed;
    if (parsed == null || parsed.readyCount == 0) return;
    setState(() => _busy = true);
    try {
      final result = await _service.importParsed(
        parsed,
        options: BulkImportOptions(
          createMissingRooms: _createMissingRooms,
          allowPaymentsWithoutBill: _allowWithoutBill,
          generateBills: _generateBills,
          billMonth: ref.read(selectedMonthProvider),
        ),
      );
      if (!mounted) return;
      final extra = [
        if (result.updated > 0) '${result.updated} updated',
        if (result.roomsCreated > 0) '${result.roomsCreated} room(s) created',
        if (result.billsGenerated > 0)
          '${result.billsGenerated} bill(s) generated',
      ];
      AppInfo.success(
        context,
        'Imported ${result.created} ${_label(parsed.kind).toLowerCase()}'
        '${result.skipped > 0 ? ', skipped ${result.skipped}' : ''}'
        '${extra.isEmpty ? '' : '. ${extra.join(', ')}'}.',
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
    final kind = _kind;
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 640, maxHeight: 760),
      title: Text(kind == null ? 'Bulk upload' : 'Bulk upload · ${_label(kind)}'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (kind == null) ...[
              const Text('Choose what you want to upload from Excel / CSV.'),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: [
                  for (final k in BulkImportKind.values)
                    SizedBox(
                      width: 140,
                      child: _KindTile(
                        label: _label(k),
                        icon: switch (k) {
                          BulkImportKind.rooms => fluent.FluentIcons.home,
                          BulkImportKind.students => fluent.FluentIcons.people,
                          BulkImportKind.payments => fluent.FluentIcons.money,
                          BulkImportKind.expenses => fluent.FluentIcons.calculator,
                        },
                        onTap: () => setState(() => _kind = k),
                      ),
                    ),
                ],
              ),
            ] else ...[
              Text(_hint(kind), style: theme.typography.caption),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  fluent.Button(
                    onPressed: _busy ? null : _downloadTemplate,
                    child: const Text('Download template'),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  fluent.FilledButton(
                    onPressed: _busy ? null : _pickFile,
                    child: const Text('Choose CSV file'),
                  ),
                  if (widget.initialKind == null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    fluent.HyperlinkButton(
                      onPressed: _busy
                          ? null
                          : () => setState(() {
                                _kind = null;
                                _parsed = null;
                                _fileName = null;
                              }),
                      child: const Text('Change type'),
                    ),
                  ],
                ],
              ),
              if (kind == BulkImportKind.students) ...[
                const SizedBox(height: AppSpacing.md),
                fluent.Checkbox(
                  checked: _createMissingRooms,
                  onChanged: (v) =>
                      setState(() => _createMissingRooms = v ?? true),
                  content: const Text('Create rooms that are not in the list yet'),
                ),
                const SizedBox(height: AppSpacing.sm),
                fluent.Checkbox(
                  checked: _generateBills,
                  onChanged: (v) => setState(() => _generateBills = v ?? false),
                  content: Text(
                    'Generate bills for ${Formatters.monthLong(ref.watch(selectedMonthProvider))}',
                  ),
                ),
              ],
              if (kind == BulkImportKind.payments) ...[
                const SizedBox(height: AppSpacing.md),
                fluent.Checkbox(
                  checked: _allowWithoutBill,
                  onChanged: (v) =>
                      setState(() => _allowWithoutBill = v ?? true),
                  content: const Text('Allow payments even if no bill exists yet'),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              if (_busy)
                const fluent.ProgressBar()
              else if (_parsed == null)
                Text(
                  _fileName == null
                      ? 'Download the template, fill the rows in Excel, save as CSV, then choose that file.'
                      : 'Could not read $_fileName.',
                  style: const TextStyle(color: AppColors.neutral),
                )
              else ...[
                Text(
                  '$_fileName · ${_parsed!.readyCount} ready'
                  '${_parsed!.issues.isEmpty ? '' : ', ${_parsed!.issues.length} row(s) with problems'}',
                  style: theme.typography.bodyStrong,
                ),
                const SizedBox(height: AppSpacing.sm),
                if (_parsed!.readyCount > 0)
                  _PreviewList(kind: kind, rows: _parsed!.rows.take(8).toList()),
                if (_parsed!.issues.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Skipped rows',
                    style: theme.typography.caption
                        ?.copyWith(color: AppColors.danger),
                  ),
                  for (final issue in _parsed!.issues.take(8))
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        'Row ${issue.row}: ${issue.message}',
                        style: const TextStyle(color: AppColors.danger),
                      ),
                    ),
                  if (_parsed!.issues.length > 8)
                    Text(
                      '+ ${_parsed!.issues.length - 8} more',
                      style: const TextStyle(color: AppColors.neutral),
                    ),
                ],
              ],
            ],
          ],
        ),
      ),
      actions: [
        fluent.Button(
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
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
              : Text(_parsed == null
                  ? 'Import'
                  : 'Import ${_parsed!.readyCount}'),
        ),
      ],
    );
  }
}

class _KindTile extends StatelessWidget {
  const _KindTile({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = fluent.FluentTheme.of(context);
    return fluent.HoverButton(
      onPressed: onTap,
      cursor: SystemMouseCursors.click,
      builder: (context, states) => Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: states.isHovered
              ? AppColors.brand.withValues(alpha: 0.10)
              : theme.cardColor,
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          border: Border.all(
            color: states.isHovered
                ? AppColors.brand
                : theme.resources.dividerStrokeColorDefault,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.brand),
            const SizedBox(height: 8),
            Text(label, style: theme.typography.bodyStrong),
          ],
        ),
      ),
    );
  }
}

class _PreviewList extends StatelessWidget {
  const _PreviewList({required this.kind, required this.rows});
  final BulkImportKind kind;
  final List<Map<String, String>> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                switch (kind) {
                  BulkImportKind.rooms =>
                    '${row['room_no']} · ${row['beds'] ?? '?'} beds · ${row['section'] ?? '-'}',
                  BulkImportKind.students =>
                    '${row['name']} · ${row['room_no'] ?? 'no room'}'
                    '${(row['bed_no'] ?? '').isEmpty ? '' : ' / bed ${row['bed_no']}'}',
                  BulkImportKind.payments =>
                    '${row['student_name']?.isNotEmpty == true ? row['student_name'] : row['student_id']} · ${row['amount']}',
                  BulkImportKind.expenses =>
                    '${row['category']} · ${row['amount']}',
                },
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        if (rows.length >= 8)
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('…', style: TextStyle(color: AppColors.neutral)),
          ),
      ],
    );
  }
}
