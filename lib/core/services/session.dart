/// Process-wide holder for the currently signed-in user.
///
/// Repositories construct their own [AuditService] with only the database, so
/// this lightweight static mirror lets the audit trail attribute mutations to
/// the active user without threading the user object through every call site.
/// The auth controller is the single writer; everything else only reads.
class AppSession {
  AppSession._();

  static int? currentUserId;
  static String? currentUserName;

  static void set({required int id, required String name}) {
    currentUserId = id;
    currentUserName = name;
  }

  static void clear() {
    currentUserId = null;
    currentUserName = null;
  }
}
