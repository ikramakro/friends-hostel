/// Domain-level exception carrying a user-friendly [message].
///
/// Repositories throw this for validation / business-rule violations so the
/// presentation layer can surface a clean info bar instead of a raw stack.
class AppException implements Exception {
  const AppException(this.message, {this.details});

  final String message;
  final String? details;

  @override
  String toString() => 'AppException: $message';
}

/// Thrown when a uniqueness / business rule is violated (duplicate ID, bed
/// already occupied, duplicate monthly bill, ...).
class ValidationException extends AppException {
  const ValidationException(super.message, {super.details});
}
