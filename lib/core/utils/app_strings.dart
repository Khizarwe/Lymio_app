/// Centralized string constants for the app.
abstract final class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'Lymio';

  // Routes (for debugging / analytics only; use AppRoutes for navigation)
  static const String routeSplash = '/splash';
  static const String routeHome = '/home';
  static const String routeScan = '/scan';
  static const String routeGuidance = '/guidance';
  static const String routeLogin = '/login';

  // Splash
  static const String splashLoading = 'Loading...';
  static const String splashTagline = 'AI Guidance for Real-World Repairs';

  // Home
  static const String homeTitle = 'Lymio';
  static const String homeGreeting = 'Welcome back';
  static const String homeSubtitle = 'Ready to fix something today?';
  static const String homeScanItem = 'Scan Item';
  static const String homeScanCardTitle = 'Scan an Item';
  static const String homeScanCardSubtitle = 'Detect broken objects instantly';
  static const String homeMyRepairs = 'My Repairs';
  static const String homeHistory = 'History';
  static const String homeRepairHistory = 'Repair History';
  static const String homeSavedGuides = 'Saved Guides';
  static const String homeSettings = 'Settings';

  // Scan
  static const String scanTitle = 'Scan Item';
  static const String scanPlaceholder = 'Camera integration coming soon';
  static const String scanCameraHint = 'Point your camera at a broken object';
  static const String scanCaptureImage = 'Capture Image';
  static const String scanUploadGallery = 'Upload From Gallery';
  static const String scanCameraNotAvailable = 'Camera preview not available';
  static const String scanCameraComingSoon = 'Live camera feed will appear here';

  // Onboarding
  static const String onboardingSkip = 'Skip';
  static const String onboardingContinue = 'Continue';
  static const String onboardingGetStarted = 'Get Started';

  // Onboarding slide 1
  static const String onboardingSlide1Title = 'Scan Broken Items';
  static const String onboardingSlide1Description =
      'Point your camera at broken items to detect the issue instantly.';

  // Onboarding slide 2
  static const String onboardingSlide2Title = 'AI Repair Guidance';
  static const String onboardingSlide2Description =
      'Get step-by-step instructions to fix everyday objects.';

  // Onboarding slide 3
  static const String onboardingSlide3Title = 'Save Money & Time';
  static const String onboardingSlide3Description =
      'Repair instead of replace using smart guidance.';

  // Scan result
  static const String scanResultTitle = 'Scan Result';
  static const String scanResultDetectedLabel = 'Detected Object';
  static const String scanResultConfidenceLabel = 'Confidence';
  static const String scanResultViewGuide = 'View Repair Guide';
  static const String scanResultScanAgain = 'Scan Again';
  static const String scanResultNoDetection = 'No repair guidance found.';
  static const String scanResultNoDetectionSub =
      'Try scanning from a different angle or in better lighting.';
  static const String scanResultBadgeHigh = 'High';
  static const String scanResultBadgeMedium = 'Medium';
  static const String scanResultBadgeLow = 'Low';

  // Guidance
  static const String guidanceTitlePrefix = 'Repair Guide: ';
  static const String guidanceStepLabel = 'Step';
  static const String guidanceMarkCompleted = 'Mark as Completed';
  static const String guidanceCompleted = 'Repair marked as completed!';
  static const String guidanceNoSteps = 'No repair steps available.';
  static const String guidanceNoStepsSub =
      'Detailed guidance will appear here once retrieved from the server.';
  static const String guidanceStepImagePlaceholder = 'Step illustration';

  // History
  static const String historyTitle = 'Repair History';
  static const String historyConfidenceLabel = 'Confidence';
  static const String historyEmptyTitle = 'No Scans Yet';
  static const String historyEmptySub =
      'Your previous scans will appear here. Start by scanning a broken object.';
  static const String historyStartScanning = 'Start Scanning';

  // Auth — Login
  static const String loginTitle = 'Welcome Back';
  static const String loginSubtitle = 'Sign in to continue';
  static const String loginEmailLabel = 'Email';
  static const String loginEmailHint = 'Enter your email';
  static const String loginPasswordLabel = 'Password';
  static const String loginPasswordHint = 'Enter your password';
  static const String loginButton = 'Log In';
  static const String loginForgotPassword = 'Forgot Password?';
  static const String loginNoAccount = "Don't have an account?";
  static const String loginSignUp = 'Sign Up';

  // Auth — Sign Up
  static const String signupTitle = 'Create Account';
  static const String signupSubtitle = 'Join Lymio to start fixing';
  static const String signupNameLabel = 'Full Name';
  static const String signupNameHint = 'Enter your full name';
  static const String signupButton = 'Create Account';
  static const String signupHaveAccount = 'Already have an account?';
  static const String signupLogin = 'Log In';
  static const String signupConfirmPasswordLabel = 'Confirm Password';
  static const String signupConfirmPasswordHint = 'Re-enter your password';
  static const String signupPasswordMismatch = 'Passwords do not match';
  static const String signupBackToLogin = 'Back to Login';

  // Settings — sections
  static const String settingsTitle = 'Settings';
  static const String settingsSectionAccount = 'Account';
  static const String settingsSectionApp = 'App';
  static const String settingsSectionSupport = 'Support';

  // Settings — Account
  static const String settingsProfile = 'Profile';
  static const String settingsLogout = 'Logout';
  static const String settingsLogoutConfirmTitle = 'Log Out';
  static const String settingsLogoutConfirmBody =
      'Are you sure you want to log out?';

  // Settings — App
  static const String settingsDarkMode = 'Dark Mode';
  static const String settingsDarkModeSub = 'Always-on dark theme';
  static const String settingsAppVersion = 'App Version';

  // Settings — Support
  static const String settingsHelp = 'Help & FAQ';
  static const String settingsReportIssue = 'Report an Issue';

  // Auth gate
  static const String authChecking = 'Checking session…';

  // Common
  static const String ok = 'OK';
  static const String cancel = 'Cancel';
  static const String retry = 'Retry';
  static const String errorGeneric = 'Something went wrong';
}
