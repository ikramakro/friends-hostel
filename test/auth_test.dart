import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:friends3_hms/app/navigation.dart';
import 'package:friends3_hms/core/constants/enums.dart';
import 'package:friends3_hms/core/database/app_database.dart';
import 'package:friends3_hms/core/providers/database_providers.dart';
import 'package:friends3_hms/core/services/seed_service.dart';
import 'package:friends3_hms/core/services/session.dart';
import 'package:friends3_hms/features/auth/domain/permissions.dart';
import 'package:friends3_hms/features/auth/presentation/auth_controller.dart';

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
  });

  tearDown(() {
    AppSession.clear();
    container.dispose();
  });

  test('login succeeds with seeded admin credentials', () async {
    final auth = container.read(authControllerProvider.notifier);
    await auth.login('admin', 'admin123');

    final user = container.read(authControllerProvider);
    expect(user, isNotNull);
    expect(user!.username, 'admin');
    expect(user.role, UserRole.superAdmin);
    expect(AppSession.currentUserId, user.id);
  });

  test('login fails with a wrong password', () async {
    final auth = container.read(authControllerProvider.notifier);
    await expectLater(auth.login('admin', 'wrong'), throwsA(anything));
    expect(container.read(authControllerProvider), isNull);
  });

  test('logout clears the session', () async {
    final auth = container.read(authControllerProvider.notifier);
    await auth.login('admin', 'admin123');
    await auth.logout();
    expect(container.read(authControllerProvider), isNull);
    expect(AppSession.currentUserId, isNull);
  });

  test('permissions gate modules by role', () {
    expect(Permissions(UserRole.superAdmin).can(AppDestination.auditLogs),
        isTrue);
    expect(Permissions(UserRole.viewer).can(AppDestination.auditLogs), isFalse);
    expect(Permissions(UserRole.viewer).can(AppDestination.staff), isFalse);
    expect(Permissions(UserRole.viewer).canWrite, isFalse);

    expect(Permissions(UserRole.accountant).can(AppDestination.billing), isTrue);
    expect(
        Permissions(UserRole.accountant).can(AppDestination.staff), isFalse);
    expect(Permissions(UserRole.manager).can(AppDestination.inventory), isTrue);
    expect(Permissions(UserRole.manager).can(AppDestination.billing), isFalse);
  });
}
