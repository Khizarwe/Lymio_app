import '../entities/auth_tokens.dart';
import '../repositories/auth_repository.dart';

/// Refreshes the authentication tokens using the current refresh token.
///
/// If the refresh is successful, it automatically persists the new tokens
/// via [AuthRepository.saveTokens].
class RefreshTokensUseCase {
  const RefreshTokensUseCase(this._repository);

  final AuthRepository _repository;

  /// Attempts to refresh tokens.
  ///
  /// Returns the new [AuthTokens] on success.
  /// Throws an [AppException] or similar if the refresh fails.
  Future<AuthTokens> call() async {
    final tokens = await _repository.refreshTokens();
    await _repository.saveTokens(tokens);
    return tokens;
  }
}
