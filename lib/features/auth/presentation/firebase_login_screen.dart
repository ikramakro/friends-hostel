import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/errors/app_exception.dart';
import 'firebase_auth_controller.dart';
import 'widgets/auth_page_layout.dart';

/// Step 1 — verify the operator against Firebase Authentication before the
/// local staff sign-in screen is shown.
class FirebaseLoginScreen extends ConsumerStatefulWidget {
  const FirebaseLoginScreen({super.key});

  @override
  ConsumerState<FirebaseLoginScreen> createState() =>
      _FirebaseLoginScreenState();
}

class _FirebaseLoginScreenState extends ConsumerState<FirebaseLoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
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
          .read(firebaseAuthControllerProvider.notifier)
          .signIn(_email.text, _password.text);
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
      subtitle: 'Management System · Cloud sign-in',
      stepLabel: 'Step 1 of 2 — Firebase account',
      footer: Text(
        'Use the email and password from your Firebase project '
        '(${AppConstants.shortName}). After cloud sign-in you will enter your '
        'local staff credentials.',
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
          label: 'Email',
          child: fluent.TextBox(
            controller: _email,
            autofocus: true,
            placeholder: 'you@example.com',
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
                : const Text('Continue with Firebase'),
          ),
        ),
      ],
    );
  }
}
