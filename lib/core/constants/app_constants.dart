/// App-wide constants (timeouts, limits, feature flags, etc.).
abstract final class AppConstants {
  AppConstants._();

  // Splash
  static const int splashDurationSeconds = 2;

  /// Total delay before navigating away from splash (ms).
  /// Must be long enough for all animations to complete (~1 200ms + pause).
  static const int splashNavigationDelayMs = 2800;

  // Network (when you add API layer)
  static const int connectTimeoutSeconds = 30;
  static const int receiveTimeoutSeconds = 30;

  // Onboarding
  static const int onboardingPageCount = 3;

  /// PageView transition duration (ms).
  static const int onboardingPageTransitionMs = 350;

  // App metadata
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // Pagination
  static const int defaultPageSize = 20;

  // API Endpoints
  static const String baseUrl = 'http://localhost:3000/api/v1';
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String refreshEndpoint = '/auth/refresh';
}
