import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart' as forui;

import 'package:friends3_hms/app/theme/app_theme.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/providers/database_providers.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/features/auth/presentation/login_screen.dart';
import 'package:friends3_hms/features/billing/presentation/billing_screen.dart';
import 'package:friends3_hms/features/dashboard/presentation/dashboard_screen.dart';
import 'package:friends3_hms/features/payments/presentation/payments_screen.dart';
import 'package:friends3_hms/features/reports/presentation/reports_screen.dart';
import 'package:friends3_hms/features/rooms/presentation/rooms_screen.dart';
import 'package:friends3_hms/features/settings/presentation/settings_screen.dart';
import 'package:friends3_hms/features/students/presentation/students_screen.dart';

/// Mounts each visible module against a real in-memory seeded database and
/// asserts no exception is thrown while building/laying it out.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late ProviderContainer container;

  setUp(() async {
    db = AppDatabase.forExecutor(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    await SeedService(db).seedIfEmpty();
    await SeedService(db).seedHostelLedgerIfEmpty();
  });

  tearDown(() {
    container.dispose();
  });

  Future<Object?> pumpScreen(
    WidgetTester tester,
    Widget screen, {
    bool dark = false,
  }) async {
    tester.view.physicalSize = const Size(1600, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: fluent.FluentApp(
          debugShowCheckedModeBanner: false,
          theme: dark ? AppTheme.fluentDark() : AppTheme.fluentLight(),
          localizationsDelegates: const [
            ...fluent.FluentLocalizations.localizationsDelegates,
            forui.FLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) => forui.FTheme(
            data: dark ? AppTheme.foruiDark() : AppTheme.foruiLight(),
            child: child ?? const SizedBox.shrink(),
          ),
          home: screen,
        ),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
    return tester.takeException();
  }

  testWidgets('Home screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const DashboardScreen()), isNull);
    expect(find.text('Home'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Home fee-status cards show paid, partial, and unpaid',
      (tester) async {
    expect(await pumpScreen(tester, const DashboardScreen()), isNull);
    expect(find.text('Paid'), findsWidgets);
    expect(find.text('Partial paid'), findsOneWidget);
    expect(find.text('Unpaid'), findsWidgets);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Home empty-beds card opens a room list', (tester) async {
    expect(await pumpScreen(tester, const DashboardScreen()), isNull);
    await tester.tap(find.text('Empty beds').first);
    await tester.pumpAndSettle();
    expect(find.text('Close'), findsOneWidget);
    expect(find.textContaining('empty bed'), findsWidgets);
    expect(find.text('All rooms'), findsWidgets);
    expect(find.text('All sections'), findsWidgets);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Rooms screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const RoomsScreen()), isNull);
    expect(find.text('Rooms'), findsWidgets);
    expect(find.text('Add'), findsWidgets);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Rooms screen builds without throwing (dark mode)',
      (tester) async {
    expect(await pumpScreen(tester, const RoomsScreen(), dark: true), isNull);
    expect(find.text('Rooms'), findsWidgets);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Students screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const StudentsScreen()), isNull);
    expect(find.text('Students'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Fee screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const BillingScreen()), isNull);
    expect(find.text('Fee'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Revenue screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const PaymentsScreen()), isNull);
    expect(find.text('Revenue'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Reports screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const ReportsScreen()), isNull);
    expect(find.text('Reports'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Config screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const SettingsScreen()), isNull);
    expect(find.text('Hostel Configuration'), findsOneWidget);
    expect(find.text('Bulk upload'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Login screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const LoginScreen()), isNull);
    expect(find.text('Sign In'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));
}
