import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/errors/app_exception.dart';
import 'auth_controller.dart';
import 'widgets/auth_page_layout.dart';

/// Local staff sign-in against the SQLite staff table.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _username = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(authControllerProvider.notifier)
          .login(_username.text, _password.text);
    } on ValidationException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = fluent.FluentTheme.of(context);

    return AuthPageLayout(
      subtitle: 'Management System · Sign in',
      footer: Text(
        'Super admin — username "${AppConstants.superAdminUsername}", '
        'password "${AppConstants.superAdminPassword}".',
        textAlign: TextAlign.center,
        style: theme.typography.caption?.copyWith(color: AppColors.neutral),
      ),
      children: [
        if (_error != null) ...[
          fluent.InfoBar(
            title: const Text('Sign-in failed'),
            content: Text(_error!),
            severity: fluent.InfoBarSeverity.error,
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        fluent.InfoLabel(
          label: 'Username',
          child: fluent.TextBox(
            controller: _username,
            autofocus: true,
            placeholder: 'e.g. ${AppConstants.superAdminUsername}',
            enabled: !_busy,
            onSubmitted: (_) => FocusScope.of(context).nextFocus(),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        fluent.InfoLabel(
          label: 'Password',
          child: fluent.PasswordBox(
            controller: _password,
            enabled: !_busy,
            onSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        fluent.FilledButton(
          onPressed: _busy ? null : _submit,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: _busy
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: fluent.ProgressRing(strokeWidth: 2),
                  )
                : const Text('Sign In'),
          ),
        ),
      ],
    );
  }
}
