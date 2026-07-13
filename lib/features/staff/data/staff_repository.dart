import 'package:drift/drift.dart';

import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/audit_service.dart';
import '../../../core/services/password_service.dart';

/// CRUD + validation for staff / admin users. Passwords are always salted and
/// hashed — never stored in plain text.
class StaffRepository {
  StaffRepository(this._db) : _audit = AuditService(_db);

  final AppDatabase _db;
  final AuditService _audit;

  Stream<List<StaffUser>> watchAll() => _db.staffDao.watchAll();

  Future<void> createUser({
    required String name,
    required String username,
    required String password,
    String? email,
    String? phone,
    UserRole role = UserRole.viewer,
    UserStatus status = UserStatus.active,
  }) async {
    if (name.trim().isEmpty) {
      throw const ValidationException('Name is required.');
    }
    if (username.trim().isEmpty) {
      throw const ValidationException('Username is required.');
    }
    if (password.length < 4) {
      throw const ValidationException('Password must be at least 4 characters.');
    }
    if (await _db.staffDao.usernameExists(username.trim())) {
      throw ValidationException('Username "$username" is already taken.');
    }
    final salt = PasswordService.generateSalt();
    final id = await _db.staffDao.createUser(
      StaffUsersCompanion.insert(
        name: name.trim(),
        username: username.trim(),
        passwordHash: PasswordService.hash(password, salt),
        salt: salt,
        email: Value(email),
        phone: Value(phone),
        role: Value(role),
        status: Value(status),
      ),
    );
    await _audit.log(
      action: 'staff_created',
      entityType: 'StaffUser',
      entityId: '$id',
      newValue: username.trim(),
    );
  }

  Future<void> updateUser(
    StaffUser existing, {
    required String name,
    required String username,
    String? email,
    String? phone,
    required UserRole role,
    required UserStatus status,
  }) async {
    if (name.trim().isEmpty) {
      throw const ValidationException('Name is required.');
    }
    if (await _db.staffDao.usernameExists(username.trim(), excludeId: existing.id)) {
      throw ValidationException('Username "$username" is already taken.');
    }
    await _db.staffDao.updateUser(
      StaffUsersCompanion(
        id: Value(existing.id),
        name: Value(name.trim()),
        username: Value(username.trim()),
        passwordHash: Value(existing.passwordHash),
        salt: Value(existing.salt),
        email: Value(email),
        phone: Value(phone),
        role: Value(role),
        status: Value(status),
        createdAt: Value(existing.createdAt),
        updatedAt: Value(DateTime.now()),
      ),
    );
    await _audit.log(
      action: 'staff_updated',
      entityType: 'StaffUser',
      entityId: existing.username,
      newValue: role.label,
    );
  }

  Future<void> changePassword(StaffUser user, String newPassword) async {
    if (newPassword.length < 4) {
      throw const ValidationException('Password must be at least 4 characters.');
    }
    final salt = PasswordService.generateSalt();
    await _db.staffDao.updateUser(
      user
          .copyWith(
            passwordHash: PasswordService.hash(newPassword, salt),
            salt: salt,
            updatedAt: DateTime.now(),
          )
          .toCompanion(true),
    );
    await _audit.log(
      action: 'staff_password_changed',
      entityType: 'StaffUser',
      entityId: user.username,
    );
  }

  Future<void> setStatus(StaffUser user, UserStatus status) async {
    await _db.staffDao.setStatus(user.id, status);
    await _audit.log(
      action: 'staff_status_changed',
      entityType: 'StaffUser',
      entityId: user.username,
      oldValue: user.status.label,
      newValue: status.label,
    );
  }
}
