import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Adds or edits a staff / admin user. Password is only set at creation; use the
/// change-password action to update it afterwards.
Future<void> showStaffFormDialog(
  BuildContext context,
  WidgetRef ref, {
  StaffUser? existing,
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _StaffFormDialog(existing: existing),
  );
}

class _StaffFormDialog extends ConsumerStatefulWidget {
  const _StaffFormDialog({this.existing});
  final StaffUser? existing;

  @override
  ConsumerState<_StaffFormDialog> createState() => _StaffFormDialogState();
}

class _StaffFormDialogState extends ConsumerState<_StaffFormDialog> {
  late final TextEditingController _name;
  late final TextEditingController _username;
  late final TextEditingController _password;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late UserRole _role;
  late UserStatus _status;
  bool _saving = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final u = widget.existing;
    _name = TextEditingController(text: u?.name ?? '');
    _username = TextEditingController(text: u?.username ?? '');
    _password = TextEditingController();
    _email = TextEditingController(text: u?.email ?? '');
    _phone = TextEditingController(text: u?.phone ?? '');
    _role = u?.role ?? UserRole.viewer;
    _status = u?.status ?? UserStatus.active;
  }

  @override
  void dispose() {
    _name.dispose();
    _username.dispose();
    _password.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final repo = ref.read(staffRepositoryProvider);
    try {
      if (_isEdit) {
        await repo.updateUser(
          widget.existing!,
          name: _name.text,
          username: _username.text,
          email: _email.text.trim().isEmpty ? null : _email.text.trim(),
          phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
          role: _role,
          status: _status,
        );
      } else {
        await repo.createUser(
          name: _name.text,
          username: _username.text,
          password: _password.text,
          email: _email.text.trim().isEmpty ? null : _email.text.trim(),
          phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
          role: _role,
          status: _status,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, _isEdit ? 'User updated.' : 'User created.');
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
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 520, maxHeight: 640),
      title: Text(_isEdit ? 'Edit User' : 'Add User'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: 'Full Name',
              isRequired: true,
              child: fluent.TextBox(controller: _name),
            ),
            FormRow(
              left: LabeledField(
                label: 'Username',
                isRequired: true,
                child: fluent.TextBox(controller: _username),
              ),
              right: LabeledField(
                label: 'Role',
                child: fluent.ComboBox<UserRole>(
                  isExpanded: true,
                  value: _role,
                  items: [
                    for (final r in UserRole.values)
                      fluent.ComboBoxItem(value: r, child: Text(r.label)),
                  ],
                  onChanged: (v) => setState(() => _role = v ?? _role),
                ),
              ),
            ),
            if (!_isEdit)
              LabeledField(
                label: 'Password',
                isRequired: true,
                child: fluent.PasswordBox(controller: _password),
              ),
            FormRow(
              left: LabeledField(
                label: 'Email',
                child: fluent.TextBox(controller: _email),
              ),
              right: LabeledField(
                label: 'Phone',
                child: fluent.TextBox(controller: _phone),
              ),
            ),
            LabeledField(
              label: 'Status',
              child: fluent.ComboBox<UserStatus>(
                isExpanded: true,
                value: _status,
                items: [
                  for (final s in UserStatus.values)
                    fluent.ComboBoxItem(value: s, child: Text(s.label)),
                ],
                onChanged: (v) => setState(() => _status = v ?? _status),
              ),
            ),
          ],
        ),
      ),
      actions: [
        fluent.Button(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        fluent.FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(_isEdit ? 'Save Changes' : 'Add User'),
        ),
      ],
    );
  }
}

/// Prompts for and sets a new password for [user].
Future<void> showChangePasswordDialog(
  BuildContext context,
  WidgetRef ref,
  StaffUser user,
) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _ChangePasswordDialog(user: user),
  );
}

class _ChangePasswordDialog extends ConsumerStatefulWidget {
  const _ChangePasswordDialog({required this.user});
  final StaffUser user;

  @override
  ConsumerState<_ChangePasswordDialog> createState() =>
      _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends ConsumerState<_ChangePasswordDialog> {
  final _password = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref
          .read(staffRepositoryProvider)
          .changePassword(widget.user, _password.text);
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, 'Password updated for ${widget.user.username}.');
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
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 420),
      title: Text('Change Password · ${widget.user.username}'),
      content: LabeledField(
        label: 'New Password',
        isRequired: true,
        child: fluent.PasswordBox(controller: _password),
      ),
      actions: [
        fluent.Button(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        fluent.FilledButton(
          onPressed: _saving ? null : _save,
          child: const Text('Update'),
        ),
      ],
    );
  }
}
