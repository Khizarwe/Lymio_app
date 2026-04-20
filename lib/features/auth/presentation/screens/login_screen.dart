import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../config/dependency_injection/injection_container.dart';
import '../../../../config/routes/app_routes.dart';
import '../../../../core/services/app_navigator.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/widgets/auth_background.dart';
import '../../../../shared/widgets/secondary_button.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_header.dart';
import '../widgets/login_form.dart';

// ============================================================================
// Login Screen
// ============================================================================

/// Professional Login screen with dynamic background and smooth animations.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final AuthController _controller;

  @override
  void initState() {
    super.initState();
    _controller = sl<AuthController>();
    _controller.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onStateChanged);
    _controller.dispose();
    super.dispose();
  }

  // ── State handler ───────────────────────────────────────────────────────────

  void _onStateChanged() {
    final state = _controller.state;

    if (state is AuthSuccess) {
      sl<AppNavigator>().replaceAll(AppRoutes.home);
      return;
    }

    if (state is AuthError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.message),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
          ),
        ),
      );
      _controller.reset();
    }
  }

  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        return AuthBackground(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.paddingLarge,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppSpacing.xxl),
                const AuthHeader(
                  title: AppStrings.loginTitle,
                  subtitle: AppStrings.loginSubtitle,
                ),
                const SizedBox(height: AppSpacing.xl),
                LoginForm(
                  isLoading: _controller.isLoading,
                  onSubmit: (email, password) =>
                      _controller.login(email: email, password: password),
                ),
                const SizedBox(height: AppSpacing.xl),
                _buildSignUpSection()
                    .animate()
                    .fadeIn(delay: 1.2.seconds)
                    .slideY(begin: 0.2),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        );
      },
    );
  }

  // ── Private builders ────────────────────────────────────────────────────────

  Widget _buildSignUpSection() {
    return Column(
      children: [
        Text(
          AppStrings.loginNoAccount,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xs),
        SecondaryButton(
          label: AppStrings.loginSignUp,
          onPressed: _controller.isLoading
              ? null
              : () => Navigator.of(context).pushNamed(AppRoutes.signup),
        ),
      ],
    );
  }
}
