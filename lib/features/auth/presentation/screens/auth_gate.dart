import 'package:flutter/material.dart';

import '../../../../config/dependency_injection/injection_container.dart';
import '../../../../config/routes/app_routes.dart';
import '../../../../core/services/app_navigator.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../../domain/usecases/check_auth_use_case.dart';

/// Entry-point after Splash that silently checks authentication state.
///
/// Resolves [CheckAuthUseCase] from the DI container, awaits the result, then
/// delegates navigation to [AppNavigator] — no [BuildContext] coupling in the
/// decision logic.
///
/// Flow:
///   • token present → [AppRoutes.home]
///   • no token      → [AppRoutes.login]
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: sl<CheckAuthUseCase>().call(),
      builder: (context, snapshot) {
        // Trigger navigation once the Future settles.
        if (snapshot.connectionState == ConnectionState.done) {
          final isAuthenticated = snapshot.data ?? false;

          // Schedule after the current build frame to avoid calling Navigator
          // while the widget tree is still being built.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            sl<AppNavigator>().replaceAll(
              isAuthenticated ? AppRoutes.home : AppRoutes.login,
            );
          });
        }

        // Always show the loading view; the screen is transient.
        return const _AuthCheckingView();
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Private widgets
// ---------------------------------------------------------------------------

class _AuthCheckingView extends StatelessWidget {
  const _AuthCheckingView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const LoadingIndicator(),
            SizedBox(height: 20),
            Text(
              AppStrings.authChecking,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
