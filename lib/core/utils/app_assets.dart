/// Centralized asset paths. Update pubspec.yaml when adding assets.
abstract final class AppAssets {
  AppAssets._();

  static const String _imagesPath = 'assets/images';
  static const String _iconsPath = 'assets/icons';
  static const String _animationsPath = 'assets/animations';

  // Images
  static const String logo = '$_imagesPath/logo.png';
  static const String logoWhite = '$_imagesPath/logo_white.png';

  // Icons (if using custom SVG/PNG)
  static const String iconScan = '$_iconsPath/scan.png';
  static const String iconRepairs = '$_iconsPath/repairs.png';
  static const String iconHistory = '$_iconsPath/history.png';

  // Animations (e.g. Lottie)
  static const String animationLoading = '$_animationsPath/loading.json';
}
