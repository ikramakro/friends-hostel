import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_data_table.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/widgets/app_info_bar.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/app_status_badge.dart';
import 'staff_form_dialog.dart';

class StaffScreen extends ConsumerWidget {
  const StaffScreen({super.key});

  Future<void> _toggleStatus(
      BuildContext context, WidgetRef ref, StaffUser u) async {
    final disabling = u.status == UserStatus.active;
    final ok = await showConfirmDialog(
      context,
      title: disabling ? 'Disable User' : 'Enable User',
      message: disabling
          ? 'Disable ${u.name}? They will no longer be able to sign in.'
          : 'Enable ${u.name}?',
      confirmLabel: disabling ? 'Disable' : 'Enable',
      destructive: disabling,
    );
    if (!ok) return;
    try {
      await ref.read(staffRepositoryProvider).setStatus(
            u,
            disabling ? UserStatus.disabled : UserStatus.active,
          );
      if (context.mounted) AppInfo.success(context, 'User updated.');
    } catch (e) {
      if (context.mounted) AppInfo.error(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final staffAsync = ref.watch(staffStreamProvider);

    return AppPage(
      title: 'Staff & Users',
      subtitle: 'Manage admin accounts and roles',
      actions: [
        fluent.FilledButton(
          onPressed: () => showStaffFormDialog(context, ref),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(fluent.FluentIcons.add),
              SizedBox(width: 6),
              Text('Add User'),
            ],
          ),
        ),
      ],
      child: staffAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorState(error: e),
        data: (users) {
          if (users.isEmpty) {
            return const AppEmptyState(
              icon: fluent.FluentIcons.security_group,
              title: 'No users',
              message: 'Add an admin or staff account.',
            );
          }
          return AppDataTable(
            columns: const [
              AppColumn('Name', flex: 3),
              AppColumn('Username', flex: 2),
              AppColumn('Role', flex: 2),
              AppColumn('Email', flex: 3),
              AppColumn('Status', flex: 2),
            ],
            rowCount: users.length,
            cellsBuilder: (i) {
              final u = users[i];
              return [
                AppCell(u.name, bold: true),
                AppCell(u.username),
                AppCell(u.role.label),
                AppCell(u.email ?? '-'),
                AppStatusBadge(
                  label: u.status.label,
                  color: u.status == UserStatus.active
                      ? AppColors.success
                      : AppColors.neutral,
                ),
              ];
            },
            rowActions: (i) {
              final u = users[i];
              return [
                fluent.IconButton(
                  icon: const Icon(fluent.FluentIcons.edit, size: 14),
                  onPressed: () => showStaffFormDialog(context, ref, existing: u),
                ),
                fluent.IconButton(
                  icon: const Icon(fluent.FluentIcons.permissions, size: 14),
                  onPressed: () => showChangePasswordDialog(context, ref, u),
                ),
                fluent.IconButton(
                  icon: Icon(
                    u.status == UserStatus.active
                        ? fluent.FluentIcons.blocked
                        : fluent.FluentIcons.completed,
                    size: 14,
                  ),
                  onPressed: () => _toggleStatus(context, ref, u),
                ),
              ];
            },
          );
        },
      ),
    );
  }
}
