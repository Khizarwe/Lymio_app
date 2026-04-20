import '../entities/auth_tokens.dart';
import '../repositories/auth_repository.dart';

/// Authenticates a user and returns their JWT token.
///
/// The caller is responsible for persisting the tokens via
/// [AuthRepository.saveTokens] after a successful result.
class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  /// Calls [AuthRepository.login] with the supplied credentials.
  ///
  /// Returns [AuthTokens] on success.
  /// Propagates exceptions thrown by the repository.
  Future<AuthTokens> call({required String email, required String password}) =>
      _repository.login(email: email, password: password);
}
