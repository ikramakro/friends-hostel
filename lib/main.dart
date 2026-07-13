import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';

import 'app/app.dart';
import 'core/constants/app_constants.dart';
import 'core/providers/database_providers.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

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

  // Create the container up front so we can seed the database before the first
  // frame, guaranteeing every screen opens with real data.
  final container = ProviderContainer();
  await container.read(seedServiceProvider).seedIfEmpty();

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const Friends3App(),
    ),
  );
}
