/// Lightweight Firebase session held in memory on desktop — avoids macOS
/// Keychain requirements that block the native Firebase Auth SDK.
class FirebaseUser {
  const FirebaseUser({
    required this.uid,
    required this.email,
  });

  final String uid;
  final String email;
}
