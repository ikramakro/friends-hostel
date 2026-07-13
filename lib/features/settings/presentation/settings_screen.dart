import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _hostelName = TextEditingController();
  final _rent = TextEditingController();
  final _food = TextEditingController();
  final _prefix = TextEditingController();
  final _currency = TextEditingController();
  bool _backupReminder = true;
  bool _initialized = false;
  bool _saving = false;

  void _syncFrom(AppSetting s) {
    if (_initialized) return;
    _hostelName.text = s.hostelName;
    _rent.text = s.defaultRent.toStringAsFixed(0);
    _food.text = s.defaultFoodFee.toStringAsFixed(0);
    _prefix.text = s.receiptPrefix;
    _currency.text = s.currencySymbol;
    _backupReminder = s.backupReminderEnabled;
    _initialized = true;
  }

  @override
  void dispose() {
    _hostelName.dispose();
    _rent.dispose();
    _food.dispose();
    _prefix.dispose();
    _currency.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref.read(settingsRepositoryProvider).update(
            hostelName: _hostelName.text,
            defaultRent: double.tryParse(_rent.text.trim()) ?? 0,
            defaultFoodFee: double.tryParse(_food.text.trim()) ?? 0,
            receiptPrefix: _prefix.text,
            currencySymbol: _currency.text,
            backupReminderEnabled: _backupReminder,
          );
      if (mounted) AppInfo.success(context, 'Settings saved.');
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
    return AppPage(
      title: 'Settings',
      subtitle: 'Configure hostel defaults and preferences',
      scrollable: true,
      child: settingsAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorState(error: e),
        data: (settings) {
          if (settings == null) {
            return const AppEmptyState(title: 'Settings unavailable');
          }
          _syncFrom(settings);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppCard(
                title: 'Hostel',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LabeledField(
                      label: 'Hostel Name',
                      isRequired: true,
                      child: fluent.TextBox(controller: _hostelName),
                    ),
                    FormRow(
                      left: LabeledField(
                        label: 'Default Rent',
                        child: fluent.TextBox(
                            controller: _rent,
                            keyboardType: TextInputType.number),
                      ),
                      right: LabeledField(
                        label: 'Default Food Fee',
                        child: fluent.TextBox(
                            controller: _food,
                            keyboardType: TextInputType.number),
                      ),
                    ),
                    FormRow(
                      left: LabeledField(
                        label: 'Receipt Prefix',
                        child: fluent.TextBox(controller: _prefix),
                      ),
                      right: LabeledField(
                        label: 'Currency Symbol',
                        child: fluent.TextBox(controller: _currency),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.sm),
                      child: fluent.ToggleSwitch(
                        checked: _backupReminder,
                        onChanged: (v) => setState(() => _backupReminder = v),
                        content: const Text('Enable backup reminders'),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Align(
                      alignment: Alignment.centerRight,
                      child: fluent.FilledButton(
                        onPressed: _saving ? null : _save,
                        child: _saving
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: fluent.ProgressRing(strokeWidth: 2))
                            : const Text('Save Settings'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              LayoutBuilder(
                builder: (context, constraints) {
                  final twoCol = constraints.maxWidth > 800;
                  final left = _CatalogCard(
                    title: 'Expense Categories',
                    items: AppConstants.defaultExpenseCategories,
                  );
                  final right = _CatalogCard(
                    title: 'User Roles',
                    items: [for (final r in UserRole.values) r.label],
                  );
                  if (!twoCol) {
                    return Column(children: [
                      left,
                      const SizedBox(height: AppSpacing.lg),
                      right,
                    ]);
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: left),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(child: right),
                    ],
                  );
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                title: 'About',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(AppConstants.appName),
                    Text('Version ${settings.systemVersion}',
                        style: const TextStyle(color: AppColors.neutral)),
                    const SizedBox(height: AppSpacing.sm),
                    const Text('Offline-first desktop hostel management.',
                        style: TextStyle(color: AppColors.neutral)),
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

class _CatalogCard extends StatelessWidget {
  const _CatalogCard({required this.title, required this.items});
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: title,
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final i in items)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.brand.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.brand.withValues(alpha: 0.2)),
              ),
              child: Text(i),
            ),
        ],
      ),
    );
  }
}
