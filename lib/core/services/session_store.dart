import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../database/app_database.dart';

/// A persisted staff sign-in that remains valid until [expiresAt].
class SessionRecord {
  const SessionRecord({required this.userId, required this.expiresAt});

  final int userId;
  final DateTime expiresAt;

  bool get isExpired => DateTime.now().isAfter(expiresAt);

  Map<String, Object> toJson() => {
        'userId': userId,
        'expiresAt': expiresAt.toIso8601String(),
      };

  static SessionRecord? fromJson(Map<String, Object?> json) {
    final userId = json['userId'];
    final expiresAt = json['expiresAt'];
    if (userId is! num || expiresAt is! String) return null;
    final parsed = DateTime.tryParse(expiresAt);
    if (parsed == null) return null;
    return SessionRecord(userId: userId.toInt(), expiresAt: parsed);
  }
}

/// Reads and writes the 24-hour local login session.
abstract class SessionStore {
  Future<SessionRecord?> read();
  Future<void> write(SessionRecord record);
  Future<void> clear();
}

/// JSON file next to the SQLite database (Application Support).
class FileSessionStore implements SessionStore {
  Future<File> _file() async {
    final dbFile = await AppDatabase.databaseFile();
    return File(p.join(dbFile.parent.path, 'auth_session.json'));
  }

  @override
  Future<SessionRecord?> read() async {
    try {
      final file = await _file();
      if (!await file.exists()) return null;
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! Map) return null;
      return SessionRecord.fromJson(Map<String, Object?>.from(decoded));
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> write(SessionRecord record) async {
    final file = await _file();
    await file.writeAsString(jsonEncode(record.toJson()));
  }

  @override
  Future<void> clear() async {
    final file = await _file();
    if (await file.exists()) {
      await file.delete();
    }
  }
}

/// In-memory store used by widget/unit tests so they never touch disk.
class MemorySessionStore implements SessionStore {
  SessionRecord? _record;

  @override
  Future<SessionRecord?> read() async => _record;

  @override
  Future<void> write(SessionRecord record) async => _record = record;

  @override
  Future<void> clear() async => _record = null;
}

final sessionStoreProvider = Provider<SessionStore>(
  (ref) => FileSessionStore(),
);
