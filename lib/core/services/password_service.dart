import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Salted SHA-256 password hashing. Passwords are never stored in plain text.
///
/// This is intentionally simple and fully offline. It is sufficient for a
/// single-device desktop app; if multi-user cloud auth is added later, migrate
/// to a slow KDF (e.g. Argon2/bcrypt) at that point.
class PasswordService {
  PasswordService._();

  static final Random _random = Random.secure();

  static String generateSalt([int length = 16]) {
    final bytes = List<int>.generate(length, (_) => _random.nextInt(256));
    return base64Url.encode(bytes);
  }

  static String hash(String password, String salt) {
    final digest = sha256.convert(utf8.encode('$salt::$password'));
    return digest.toString();
  }

  static bool verify(String password, String salt, String expectedHash) {
    return hash(password, salt) == expectedHash;
  }
}
