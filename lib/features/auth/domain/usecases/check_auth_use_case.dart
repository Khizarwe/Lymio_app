import '../repositories/auth_repository.dart';

/// Checks whether the current user has an active session.
///
/// Single-responsibility use case: reads the token from [AuthRepository]
/// and returns the result. The caller decides how to react.
class CheckAuthUseCase {
  const CheckAuthUseCase(this._repository);

  final AuthRepository _repository;

  /// Returns `true` if a JWT token exists and is non-empty.
  Future<bool> call() => _repository.isAuthenticated();
}
