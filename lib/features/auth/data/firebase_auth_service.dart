import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;

import '../../../core/errors/app_exception.dart';
import '../../../firebase_options.dart';
import '../domain/firebase_user.dart';

/// Verifies Firebase email/password credentials.
///
/// On desktop (macOS / Windows) this uses the Firebase Identity Toolkit REST
/// API so sign-in works without Keychain entitlements or Apple provisioning
/// profiles. The native SDK is only used on other platforms.
class FirebaseAuthService {
  FirebaseUser? _currentUser;

  FirebaseUser? get currentUser => _currentUser;

  Future<void> signInWithEmail(String email, String password) async {
    final trimmed = email.trim();
    if (trimmed.isEmpty || password.isEmpty) {
      throw const ValidationException('Enter your email and password.');
    }

    if (_isDesktop) {
      _currentUser = await _signInWithRest(trimmed, password);
      return;
    }

    // Mobile / web targets can use the native SDK when added later.
    throw const ValidationException(
      'Firebase sign-in is only configured for desktop builds.',
    );
  }

  Future<void> signOut() async {
    _currentUser = null;
  }

  bool get _isDesktop =>
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.windows;

  Future<FirebaseUser> _signInWithRest(String email, String password) async {
    final apiKey = DefaultFirebaseOptions.currentPlatform.apiKey;
    final client = HttpClient();
    try {
      final request = await client.postUrl(
        Uri.parse(
          'https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword'
          '?key=$apiKey',
        ),
      );
      request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      request.write(jsonEncode({
        'email': email,
        'password': password,
        'returnSecureToken': true,
      }));

      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();

      if (response.statusCode != 200) {
        throw ValidationException(_restMessage(body));
      }

      final data = jsonDecode(body) as Map<String, dynamic>;
      final uid = data['localId'] as String?;
      final userEmail = data['email'] as String?;
      if (uid == null || userEmail == null) {
        throw const ValidationException('Firebase sign-in failed. Please try again.');
      }
      return FirebaseUser(uid: uid, email: userEmail);
    } on SocketException {
      throw const ValidationException(
        'Network error. Check your connection and try again.',
      );
    } on HttpException {
      throw const ValidationException(
        'Network error. Check your connection and try again.',
      );
    } finally {
      client.close();
    }
  }

  static String _restMessage(String body) {
    try {
      final json = jsonDecode(body) as Map<String, dynamic>;
      final error = json['error'] as Map<String, dynamic>?;
      final message = error?['message'] as String?;
      return switch (message) {
        'INVALID_EMAIL' => 'Enter a valid email address.',
        'USER_DISABLED' => 'This Firebase account has been disabled.',
        'TOO_MANY_ATTEMPTS_TRY_LATER' =>
          'Too many attempts. Wait a moment and try again.',
        'EMAIL_NOT_FOUND' || 'INVALID_PASSWORD' || 'INVALID_LOGIN_CREDENTIALS' =>
          'Invalid email or password.',
        _ => message ?? 'Firebase sign-in failed. Please try again.',
      };
    } catch (_) {
      return 'Firebase sign-in failed. Please try again.';
    }
  }
}
