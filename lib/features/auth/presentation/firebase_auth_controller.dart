import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/firebase_auth_service.dart';
import '../domain/firebase_user.dart';

/// Tracks the signed-in Firebase user. Step one of the two-step auth gate —
/// local staff credentials are verified separately in [AuthController].
class FirebaseAuthController extends Notifier<FirebaseUser?> {
  late final FirebaseAuthService _service;

  @override
  FirebaseUser? build() {
    _service = FirebaseAuthService();
    return _service.currentUser;
  }

  bool get isAuthenticated => state != null;

  String? get email => state?.email;

  Future<void> signIn(String email, String password) async {
    await _service.signInWithEmail(email, password);
    state = _service.currentUser;
  }

  Future<void> signOut() async {
    await _service.signOut();
    state = null;
  }
}

final firebaseAuthControllerProvider =
    NotifierProvider<FirebaseAuthController, FirebaseUser?>(
  FirebaseAuthController.new,
);
