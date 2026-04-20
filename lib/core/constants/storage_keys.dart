/// Centralised keys for secure storage.
///
/// Add every storage key here so there are no magic strings scattered across
/// the codebase.
abstract final class StorageKeys {
  StorageKeys._();

  /// JWT access token stored after successful authentication.
  static const String accessToken = 'access_token';

  /// JWT refresh token used to obtain a new access token.
  static const String refreshToken = 'refresh_token';

  /// Flag to track if the user has completed or skipped onboarding.
  static const String onboardingCompleted = 'onboarding_completed';

  /// User's first name for display.
  static const String userFirstName = 'user_first_name';

  /// User's last name for display.
  static const String userLastName = 'user_last_name';
}
