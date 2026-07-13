import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:forui/forui.dart' as forui;

import '../core/constants/app_constants.dart';
import '../core/providers/ui_providers.dart';
import '../features/auth/presentation/auth_controller.dart';
import '../features/auth/presentation/firebase_auth_controller.dart';
import '../features/auth/presentation/firebase_login_screen.dart';
import '../features/auth/presentation/login_screen.dart';
import 'desktop_shell.dart';
import 'theme/app_theme.dart';

/// Root application widget. Wires up the Fluent theme for the desktop shell and
/// wraps the whole navigator in a Forui [forui.FTheme] so Forui components
/// (cards, etc.) resolve their styling anywhere in the tree.
class Friends3App extends ConsumerWidget {
  const Friends3App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final isDark = mode == fluent.ThemeMode.dark;
    final staffSignedIn = ref.watch(authControllerProvider) != null;
    final firebaseSignedIn = ref.watch(firebaseAuthControllerProvider) != null;

    final Widget home;
    if (staffSignedIn) {
      home = const DesktopShell();
    } else if (firebaseSignedIn) {
      home = const LoginScreen();
    } else {
      home = const FirebaseLoginScreen();
    }

    return fluent.FluentApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      themeMode: mode,
      theme: AppTheme.fluentLight(),
      darkTheme: AppTheme.fluentDark(),
      localizationsDelegates: const [
        ...fluent.FluentLocalizations.localizationsDelegates,
        forui.FLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return forui.FTheme(
          data: isDark ? AppTheme.foruiDark() : AppTheme.foruiLight(),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: home,
    );
  }
}
