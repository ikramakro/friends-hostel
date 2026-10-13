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
import 'package:friends3_hms/core/services/session_store.dart';
import 'package:friends3_hms/features/auth/domain/permissions.dart';
import 'package:friends3_hms/features/auth/presentation/auth_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late ProviderContainer container;

  setUp(() async {
    db = AppDatabase.forExecutor(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        sessionStoreProvider.overrideWithValue(MemorySessionStore()),
      ],
    );
    await SeedService(db).seedIfEmpty();
  });

  tearDown(() {
    AppSession.clear();
    container.dispose();
  });

  test('login succeeds with seeded super admin credentials', () async {
    final auth = container.read(authControllerProvider.notifier);
    await auth.login('akro@gmail.com', 'akro1234');

    final user = container.read(authControllerProvider);
    expect(user, isNotNull);
    expect(user!.username, 'akro@gmail.com');
    expect(user.email, 'akro@gmail.com');
    expect(user.role, UserRole.superAdmin);
    expect(AppSession.currentUserId, user.id);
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

  test('restoreSession keeps a login valid for 24 hours', () async {
    final store = container.read(sessionStoreProvider);
    await container.read(authControllerProvider.notifier).login(
          'akro@gmail.com',
          'akro1234',
        );
    final saved = await store.read();
    expect(saved, isNotNull);
    expect(saved!.isExpired, isFalse);
    expect(
      saved.expiresAt.difference(DateTime.now()).inHours,
      greaterThanOrEqualTo(23),
    );

    AppSession.clear();
    final next = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        sessionStoreProvider.overrideWithValue(store),
      ],
    );
    addTearDown(next.dispose);
    await next.read(authControllerProvider.notifier).restoreSession();
    final restored = next.read(authControllerProvider);
    expect(restored, isNotNull);
    expect(restored!.username, 'akro@gmail.com');
    expect(AppSession.currentUserId, restored.id);
  });

  test('restoreSession ignores an expired session', () async {
    await container.read(authControllerProvider.notifier).login(
          'admin',
          'admin123',
        );
    await container.read(sessionStoreProvider).write(
          SessionRecord(
            userId: container.read(authControllerProvider)!.id,
            expiresAt: DateTime.now().subtract(const Duration(minutes: 1)),
          ),
        );

    AppSession.clear();
    final next = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        sessionStoreProvider.overrideWithValue(
          container.read(sessionStoreProvider),
        ),
      ],
    );
    addTearDown(next.dispose);
    await next.read(authControllerProvider.notifier).restoreSession();
    expect(next.read(authControllerProvider), isNull);
    expect(await container.read(sessionStoreProvider).read(), isNull);
  });

  test('logout prevents restoreSession from signing back in', () async {
    final auth = container.read(authControllerProvider.notifier);
    await auth.login('admin', 'admin123');
    await auth.logout();

    await auth.restoreSession();
    expect(container.read(authControllerProvider), isNull);
  });

  test('all roles can open rooms, students, fee and revenue', () {
    for (final role in UserRole.values) {
      final permissions = Permissions(role);
      expect(permissions.can(AppDestination.home), isTrue);
      expect(permissions.can(AppDestination.rooms), isTrue);
      expect(permissions.can(AppDestination.students), isTrue);
      expect(permissions.can(AppDestination.fee), isTrue);
      expect(permissions.can(AppDestination.revenue), isTrue);
      expect(permissions.can(AppDestination.reports), isTrue);
      expect(permissions.can(AppDestination.config), isTrue);
    }
    expect(Permissions(UserRole.viewer).canWrite, isFalse);
    expect(Permissions(UserRole.superAdmin).canWrite, isTrue);
  });
}
