/// Base exception for app-level errors.
abstract class AppException implements Exception {
  const AppException(this.message, [this.code]);

  final String message;
  final String? code;

  @override
  String toString() => 'AppException: $message${code != null ? ' (code: $code)' : ''}';
}

/// Generic failure for presentation layer.
class Failure {
  const Failure(this.message, [this.code]);

  final String message;
  final String? code;
}
