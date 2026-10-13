import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/services/audit_service.dart';
import '../../../core/services/password_service.dart';
import '../../../core/services/session.dart';
import '../../../core/services/session_store.dart';
import '../domain/permissions.dart';

/// Holds the currently authenticated staff user (null when signed out) and
/// exposes the login / logout flow. Credentials are verified against the salted
/// password hash stored in the staff table — nothing is compared in plain text.
class AuthController extends Notifier<StaffUser?> {
  @override
  StaffUser? build() => null;

  AppDatabase get _db => ref.read(databaseProvider);
  SessionStore get _sessions => ref.read(sessionStoreProvider);

  bool get isAuthenticated => state != null;

  Permissions? get permissions =>
      state == null ? null : Permissions(state!.role);

  /// Re-applies a stored session if it is still within 24 hours and the user
  /// is still active. Call once at startup before the first frame.
  Future<void> restoreSession() async {
    final stored = await _sessions.read();
    if (stored == null) return;
    if (stored.isExpired) {
      await _sessions.clear();
      return;
    }
    final user = await _db.staffDao.findById(stored.userId);
    if (user == null || user.status != UserStatus.active) {
      await _sessions.clear();
      return;
    }
    _applyUser(user);
  }

  Future<void> login(String username, String password) async {
    final name = username.trim();
    if (name.isEmpty || password.isEmpty) {
      throw const ValidationException('Enter your username and password.');
    }
    final user = await _db.staffDao.findByUsername(name) ??
        await _db.staffDao.findByEmail(name);
    if (user == null ||
        !PasswordService.verify(password, user.salt, user.passwordHash)) {
      throw const ValidationException('Invalid username or password.');
    }
    if (user.status != UserStatus.active) {
      throw const ValidationException(
          'This account is disabled. Contact an administrator.');
    }
    _applyUser(user);
    await _sessions.write(
      SessionRecord(
        userId: user.id,
        expiresAt: DateTime.now().add(AppConstants.sessionDuration),
      ),
    );
    await AuditService(_db).log(
      action: 'user_login',
      entityType: 'StaffUser',
      entityId: user.username,
    );
  }

  Future<void> logout() async {
    final user = state;
    if (user != null) {
      await AuditService(_db).log(
        action: 'user_logout',
        entityType: 'StaffUser',
        entityId: user.username,
      );
    }
    await _sessions.clear();
    AppSession.clear();
    state = null;
  }

  void _applyUser(StaffUser user) {
    AppSession.set(id: user.id, name: user.name);
    state = user;
  }
}

final authControllerProvider =
    NotifierProvider<AuthController, StaffUser?>(AuthController.new);

/// Convenience access to the current user's permission set. Rebuilds whenever
/// the signed-in user changes.
final permissionsProvider = Provider<Permissions?>((ref) {
  final user = ref.watch(authControllerProvider);
  return user == null ? null : Permissions(user.role);
});
