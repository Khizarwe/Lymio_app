import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../config/dependency_injection/injection_container.dart';
import '../../../../config/routes/app_routes.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/mesh_background.dart';
import '../../../auth/domain/repositories/auth_repository.dart';

/// Entry point screen of the app.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final AuthRepository _authRepository;

  @override
  void initState() {
    super.initState();
    _authRepository = sl<AuthRepository>();
    _scheduleNavigation();
  }

  Future<void> _scheduleNavigation() async {
    // Longer delay for a premium feel and to let animations breathe
    await Future.delayed(
      Duration(milliseconds: AppConstants.splashNavigationDelayMs + 1000),
    );
    if (!mounted) return;

    final onboardingCompleted = await _authRepository.isOnboardingCompleted();

    if (onboardingCompleted) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.authGate);
    } else {
      Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      withPadding: false,
      extendBodyBehindAppBar: true,
      body: MeshBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildAppName(),
              const SizedBox(height: AppSpacing.md),
              _buildLoadingBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppName() {
    final letters = AppStrings.appName.split('');

    return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(letters.length, (index) {
            return Text(
                  letters[index],
                  style: AppTextStyles.displayMedium.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w900,
                    letterSpacing: letters[index] == ' ' ? 12 : 8,
                    shadows: [
                      Shadow(
                        color: AppColors.accent.withValues(alpha: 0.3),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                )
                .animate()
                .fadeIn(delay: (index * 100).ms, duration: 800.ms)
                .scale(
                  begin: const Offset(0.5, 0.5),
                  end: const Offset(1, 1),
                  curve: Curves.easeOutBack,
                  delay: (index * 100).ms,
                );
          }),
        )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .shimmer(
          delay: 2.seconds,
          duration: 3.seconds,
          color: AppColors.accent.withValues(alpha: 0.1),
        );
  }

  Widget _buildLoadingBar() {
    return Container(
      width: 120,
      height: 2,
      decoration: BoxDecoration(
        color: AppColors.textTertiary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(1),
      ),
      child: Stack(
        children: [
          Container(
                width: 40,
                height: 2,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(1),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.5),
                      blurRadius: 4,
                    ),
                  ],
                ),
              )
              .animate(onPlay: (c) => c.repeat())
              .moveX(
                begin: -40,
                end: 120,
                duration: 1.5.seconds,
                curve: Curves.easeInOutSine,
              ),
        ],
      ),
    ).animate().fadeIn(delay: 1.seconds);
  }
}
