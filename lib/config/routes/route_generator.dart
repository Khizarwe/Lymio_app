import 'package:flutter/material.dart';

import '../../features/auth/presentation/screens/auth_gate.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/guidance/presentation/screens/guidance_screen.dart';
import '../../features/history/presentation/screens/history_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/scan/presentation/screens/scan_result_screen.dart';
import '../../features/scan/presentation/screens/scan_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../routes/app_routes.dart';

/// Generates named routes with optional page transitions.
class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _fadeRoute(
          const SplashScreen(),
          settings: settings,
        );
      case AppRoutes.authGate:
        return _fadeRoute(
          const AuthGate(),
          settings: settings,
        );
      case AppRoutes.onboarding:
        return _fadeRoute(
          const OnboardingScreen(),
          settings: settings,
        );
      case AppRoutes.home:
        return _slideRoute(
          const HomeScreen(),
          settings: settings,
        );
      case AppRoutes.scan:
        return _slideRoute(
          const ScanScreen(),
          settings: settings,
        );
      case AppRoutes.scanResult:
        return _slideRoute(
          const ScanResultScreen(),
          settings: settings,
        );
      case AppRoutes.guidance:
        return _slideRoute(
          const GuidanceScreen(),
          settings: settings,
        );
      case AppRoutes.history:
        return _slideRoute(
          const HistoryScreen(),
          settings: settings,
        );
      case AppRoutes.settings:
        return _slideRoute(
          const SettingsScreen(),
          settings: settings,
        );
      case AppRoutes.login:
        return _fadeRoute(
          const LoginScreen(),
          settings: settings,
        );
      case AppRoutes.signup:
        return _slideRoute(
          const SignupScreen(),   // now resolved from signup_screen.dart
          settings: settings,
        );
      default:
        return _fadeRoute(
          _NotFoundPage(routeName: settings.name ?? 'unknown'),
          settings: settings,
        );
    }
  }

  static PageRouteBuilder<dynamic> _fadeRoute(
    Widget page, {
    required RouteSettings settings,
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static PageRouteBuilder<dynamic> _slideRoute(
    Widget page, {
    required RouteSettings settings,
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: Curves.easeInOut),
        );
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}

class _NotFoundPage extends StatelessWidget {
  const _NotFoundPage({required this.routeName});

  final String routeName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Route not found: $routeName'),
      ),
    );
  }
}
