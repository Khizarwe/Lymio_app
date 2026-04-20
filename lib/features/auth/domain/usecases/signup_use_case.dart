import '../entities/auth_tokens.dart';
import '../repositories/auth_repository.dart';

/// Registers a new user and returns their JWT tokens.
class SignupUseCase {
  const SignupUseCase(this._repository);

  final AuthRepository _repository;

  /// Returns [AuthTokens] on success.
  Future<AuthTokens> call({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) => _repository.signup(
    firstName: firstName,
    lastName: lastName,
    email: email,
    password: password,
  );
}
