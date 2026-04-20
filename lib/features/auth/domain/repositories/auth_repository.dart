import '../entities/auth_tokens.dart';

/// Contract for authentication state management.
///
/// All use cases depend on this interface. The implementation lives in the
/// data layer so the domain stays framework-free.
abstract class AuthRepository {
  /// Returns `true` when valid tokens are present in secure storage.
  Future<bool> isAuthenticated();

  /// Authenticates the user with [email] and [password].
  ///
  /// Returns [AuthTokens] on success.
  /// Throws an [Exception] on invalid credentials or network failure.
  Future<AuthTokens> login({required String email, required String password});

  /// Registers a new user with the supplied profile details.
  ///
  /// Returns [AuthTokens] on success.
  /// Throws an [Exception] on duplicate email or network failure.
  Future<AuthTokens> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });

  /// Refreshes the access token using the stored refresh token.
  ///
  /// Returns the new set of [AuthTokens] on success.
  Future<AuthTokens> refreshTokens();

  /// Persists [tokens] so subsequent calls to [isAuthenticated] return `true`.
  Future<void> saveTokens(AuthTokens tokens);

  /// Retrieves the stored tokens, or `null` if none exist.
  Future<AuthTokens?> getTokens();

  /// Removes all stored tokens, effectively logging the user out.
  Future<void> clearTokens();

  /// Checks if the user has completed the onboarding flow.
  Future<bool> isOnboardingCompleted();

  /// Marks the onboarding flow as completed or skipped.
  Future<void> setOnboardingCompleted(bool value);

  /// Retrieves the stored user's first name, or `null` if not saved.
  Future<String?> getUserFirstName();
}
