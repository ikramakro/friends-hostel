import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';

import 'app/app.dart';
import 'core/constants/app_constants.dart';
import 'core/providers/database_providers.dart';
import 'features/auth/presentation/auth_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isMacOS) {
    await FilePicker.skipEntitlementsChecks();
  }

  // Configure the desktop window (size, min size, centered, custom title).
  await windowManager.ensureInitialized();
  const windowOptions = WindowOptions(
    size: Size(1360, 860),
    minimumSize: Size(1024, 680),
    center: true,
    title: AppConstants.appName,
    titleBarStyle: TitleBarStyle.normal,
  );
  await windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });

  // Create the container up front so settings and staff accounts exist before
  // the first frame. Hostel records start empty.
  final container = ProviderContainer();
  await container.read(seedServiceProvider).seedIfEmpty();
  await container.read(seedServiceProvider).ensureSuperAdmin();
  await container.read(seedServiceProvider).clearDefaultSecurityDeposit();
  await container.read(seedServiceProvider).seedHostelLedgerIfEmpty();
  await container.read(seedServiceProvider).seedHostel2Admissions();
  await container.read(seedServiceProvider).applySep2026HandMarkedPaid();
  await container.read(authControllerProvider.notifier).restoreSession();

  runApp(
    UncontrolledProviderScope(container: container, child: const Friends3App()),
  );
}
