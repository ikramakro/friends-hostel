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
import 'package:friends3_hms/features/audit_logs/presentation/audit_logs_screen.dart';
import 'package:friends3_hms/features/auth/presentation/login_screen.dart';
import 'package:friends3_hms/features/backup/presentation/backup_screen.dart';
import 'package:friends3_hms/features/billing/presentation/billing_screen.dart';
import 'package:friends3_hms/features/complaints/presentation/complaints_screen.dart';
import 'package:friends3_hms/features/dashboard/presentation/dashboard_screen.dart';
import 'package:friends3_hms/features/expenses/presentation/expenses_screen.dart';
import 'package:friends3_hms/features/help/presentation/help_screen.dart';
import 'package:friends3_hms/features/inventory/presentation/inventory_screen.dart';
import 'package:friends3_hms/features/leave/presentation/leave_screen.dart';
import 'package:friends3_hms/features/payments/presentation/payments_screen.dart';
import 'package:friends3_hms/features/receipts/presentation/receipts_screen.dart';
import 'package:friends3_hms/features/reports/presentation/reports_screen.dart';
import 'package:friends3_hms/features/rooms/presentation/rooms_screen.dart';
import 'package:friends3_hms/features/settings/presentation/settings_screen.dart';
import 'package:friends3_hms/features/staff/presentation/staff_screen.dart';
import 'package:friends3_hms/features/students/presentation/students_screen.dart';
import 'package:friends3_hms/features/visitors/presentation/visitors_screen.dart';

/// Mounts every screen against a real in-memory seeded database and asserts no
/// exception is thrown while building/laying it out. This deterministically
/// exercises the same code paths the running desktop app hits when navigating.
///
/// We only assert on the synchronously-rendered page titles + "no exception":
/// data-dependent content (KPIs, lists) resolves asynchronously and Fluent runs
/// continuous animations, so pumpAndSettle / timing-based content asserts are
/// unreliable. Data correctness is covered by dashboard_repo_test.dart.
void main() {
  // A fresh AppDatabase is created per test; silence drift's (harmless here)
  // "multiple databases" debug warning.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late ProviderContainer container;

  setUp(() async {
    db = AppDatabase.forExecutor(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    await SeedService(db).seedIfEmpty();
  });

  tearDown(() {
    // Intentionally not awaiting db.close(): closing an in-memory executor with
    // active drift stream subscriptions can hang the test isolate. Disposing the
    // container cancels the subscriptions; the db is discarded with the isolate.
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

  testWidgets('Dashboard builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const DashboardScreen()), isNull);
    expect(find.text('Dashboard'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Dashboard builds without throwing (dark mode)', (tester) async {
    expect(await pumpScreen(tester, const DashboardScreen(), dark: true), isNull);
    expect(find.text('Dashboard'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Students screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const StudentsScreen()), isNull);
    expect(find.text('Students'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Rooms screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const RoomsScreen()), isNull);
    expect(find.text('Rooms & Beds'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Billing screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const BillingScreen()), isNull);
    expect(find.text('Monthly Billing'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Payments screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const PaymentsScreen()), isNull);
    expect(find.text('Payments'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Receipts screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const ReceiptsScreen()), isNull);
    expect(find.text('Receipts'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Expenses screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const ExpensesScreen()), isNull);
    expect(find.text('Expenses'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Complaints screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const ComplaintsScreen()), isNull);
    expect(find.text('Complaints & Maintenance'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Inventory screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const InventoryScreen()), isNull);
    expect(find.text('Inventory & Assets'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Staff screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const StaffScreen()), isNull);
    expect(find.text('Staff & Users'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Settings screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const SettingsScreen()), isNull);
    expect(find.text('Settings'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Backup screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const BackupScreen()), isNull);
    expect(find.text('Backup & Restore'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Audit Logs screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const AuditLogsScreen()), isNull);
    expect(find.text('Audit Logs'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Reports screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const ReportsScreen()), isNull);
    expect(find.text('Reports'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Help screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const HelpScreen()), isNull);
    expect(find.text('Help'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Visitors screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const VisitorsScreen()), isNull);
    expect(find.text('Visitor Log'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Leave screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const LeaveScreen()), isNull);
    expect(find.text('Leave & Exit Log'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));

  testWidgets('Login screen builds without throwing', (tester) async {
    expect(await pumpScreen(tester, const LoginScreen()), isNull);
    expect(find.text('Sign In'), findsOneWidget);
  }, timeout: const Timeout(Duration(seconds: 30)));
}
