import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/services/bulk_import_service.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../import/presentation/bulk_import_dialog.dart';
import '../../import/presentation/google_form_intake_dialog.dart';

/// Hostel-wide configuration: identity, default rent/food, and receipt details.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _hostelName = TextEditingController();
  final _address = TextEditingController();
  final _contact = TextEditingController();
  final _rent = TextEditingController();
  final _food = TextEditingController();
  final _deposit = TextEditingController();
  final _beds = TextEditingController();
  final _prefix = TextEditingController();
  final _currency = TextEditingController();
  bool _initialized = false;
  bool _saving = false;
  bool _backupReminder = true;

  void _syncFrom(AppSetting s) {
    if (_initialized) return;
    _hostelName.text = s.hostelName;
    _address.text = s.hostelAddress ?? '';
    _contact.text = s.hostelContact ?? '';
    _rent.text = s.defaultRent.toStringAsFixed(0);
    _food.text = s.defaultFoodFee.toStringAsFixed(0);
    _deposit.text = s.defaultSecurityDeposit.toStringAsFixed(0);
    _beds.text = '${s.defaultBedsPerRoom}';
    _prefix.text = s.receiptPrefix;
    _currency.text = s.currencySymbol;
    _backupReminder = s.backupReminderEnabled;
    _initialized = true;
  }

  @override
  void dispose() {
    _hostelName.dispose();
    _address.dispose();
    _contact.dispose();
    _rent.dispose();
    _food.dispose();
    _deposit.dispose();
    _beds.dispose();
    _prefix.dispose();
    _currency.dispose();
    super.dispose();
  }

  double _money(TextEditingController c) =>
      double.tryParse(c.text.trim()) ?? 0;

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref.read(settingsRepositoryProvider).update(
            hostelName: _hostelName.text,
            hostelAddress: _address.text,
            hostelContact: _contact.text,
            defaultRent: _money(_rent),
            defaultFoodFee: _money(_food),
            defaultSecurityDeposit: _money(_deposit),
            defaultBedsPerRoom: int.tryParse(_beds.text.trim()) ?? 0,
            receiptPrefix: _prefix.text,
            currencySymbol: _currency.text,
            backupReminderEnabled: _backupReminder,
          );
      if (mounted) {
        AppInfo.success(
          context,
          'Hostel configuration saved. New students and rooms will use these defaults.',
        );
      }
    } on ValidationException catch (e) {
      if (mounted) AppInfo.error(context, e.message);
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(settingsStreamProvider);
    final canWrite = ref.watch(permissionsProvider)?.canWrite ?? true;

    return AppPage(
      title: 'Hostel Configuration',
      subtitle: 'Default rent, food, and hostel details used across the app',
      actions: [
        fluent.FilledButton(
          onPressed: (!canWrite || _saving) ? null : _save,
          child: _saving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: fluent.ProgressRing(strokeWidth: 2),
                )
              : const Text('Save'),
        ),
      ],
      scrollable: true,
      child: settingsAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorState(error: e),
        data: (settings) {
          if (settings == null) {
            return const AppEmptyState(title: 'Configuration unavailable');
          }
          _syncFrom(settings);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppCard(
                title: 'Hostel identity',
                subtitle: 'Shown on receipts and the home screen',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LabeledField(
                      label: 'Hostel Name',
                      isRequired: true,
                      child: fluent.TextBox(
                        controller: _hostelName,
                        enabled: canWrite,
                        placeholder: 'e.g. Friends 3 Hostel',
                      ),
                    ),
                    LabeledField(
                      label: 'Address',
                      child: fluent.TextBox(
                        controller: _address,
                        enabled: canWrite,
                        maxLines: 2,
                        placeholder: 'Street, area, city',
                      ),
                    ),
                    LabeledField(
                      label: 'Contact number',
                      child: fluent.TextBox(
                        controller: _contact,
                        enabled: canWrite,
                        placeholder: 'e.g. 0300 1234567',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                title: 'Default charges',
                subtitle:
                    'Filled automatically when you add a student. Existing students keep their own rates.',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FormRow(
                      left: LabeledField(
                        label: 'Monthly rent',
                        child: fluent.TextBox(
                          controller: _rent,
                          enabled: canWrite,
                          placeholder: '12000',
                        ),
                      ),
                      right: LabeledField(
                        label: 'Monthly food fee',
                        child: fluent.TextBox(
                          controller: _food,
                          enabled: canWrite,
                          placeholder: '5000',
                        ),
                      ),
                    ),
                    LabeledField(
                      label: 'Security deposit',
                      child: fluent.TextBox(
                        controller: _deposit,
                        enabled: canWrite,
                        placeholder: '0',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                title: 'Rooms & receipts',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FormRow(
                      left: LabeledField(
                        label: 'Default beds per room',
                        child: fluent.TextBox(
                          controller: _beds,
                          enabled: canWrite,
                          placeholder: '4',
                        ),
                      ),
                      right: LabeledField(
                        label: 'Currency',
                        child: fluent.TextBox(
                          controller: _currency,
                          enabled: canWrite,
                          placeholder: 'PKR',
                        ),
                      ),
                    ),
                    LabeledField(
                      label: 'Receipt prefix',
                      child: fluent.TextBox(
                        controller: _prefix,
                        enabled: canWrite,
                        placeholder: 'FR3',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (canWrite)
                AppCard(
                  title: 'Bulk upload',
                  subtitle:
                      'Import rooms, students, payments, or expenses from an Excel/CSV file',
                  child: Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.md,
                    children: [
                      for (final kind in BulkImportKind.values)
                        fluent.Button(
                          onPressed: () => showBulkImportDialog(
                            context,
                            ref,
                            kind: kind,
                          ),
                          child: Text(switch (kind) {
                            BulkImportKind.rooms => 'Rooms',
                            BulkImportKind.students => 'Students',
                            BulkImportKind.payments => 'Payments',
                            BulkImportKind.expenses => 'Expenses',
                          }),
                        ),
                      fluent.HyperlinkButton(
                        onPressed: () => showBulkImportDialog(context, ref),
                        child: const Text('See all options'),
                      ),
                    ],
                  ),
                ),
              if (canWrite) const SizedBox(height: AppSpacing.lg),
              if (canWrite)
                AppCard(
                  title: 'Google Form',
                  subtitle:
                      'Let students submit their own details, then import the responses',
                  child: Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.md,
                    children: [
                      fluent.FilledButton(
                        onPressed: () =>
                            showGoogleFormIntakeDialog(context, ref),
                        child: const Text('Set up / import Google Form'),
                      ),
                    ],
                  ),
                ),
              if (canWrite) const SizedBox(height: AppSpacing.lg),
              AppCard(
                title: 'About',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(AppConstants.appName),
                    Text(
                      'Version ${settings.systemVersion}',
                      style: const TextStyle(color: AppColors.neutral),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
