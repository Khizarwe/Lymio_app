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
import '../widgets/signup_form.dart';

/// Professional Signup screen with dynamic background and smooth animations.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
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
                const SizedBox(height: AppSpacing.xl),
                const AuthHeader(
                      title: AppStrings.signupTitle,
                      subtitle: AppStrings.signupSubtitle,
                    )
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: -0.15, curve: Curves.easeOut),
                const SizedBox(height: AppSpacing.lg),
                SignupForm(
                      isLoading: _controller.isLoading,
                      onSubmit: (firstName, lastName, email, password) =>
                          _controller.signup(
                            firstName: firstName,
                            lastName: lastName,
                            email: email,
                            password: password,
                          ),
                    )
                    .animate()
                    .fadeIn(duration: 500.ms, delay: 100.ms)
                    .slideY(begin: 0.1, curve: Curves.easeOut),
                const SizedBox(height: AppSpacing.lg),
                _buildBackToLogin()
                    .animate()
                    .fadeIn(delay: 1.2.seconds)
                    .slideY(begin: 0.2),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        );
      },
    );
  }

  // ── Private builders ────────────────────────────────────────────────────────

  Widget _buildBackToLogin() {
    return Column(
      children: [
        Text(
          AppStrings.signupHaveAccount,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        SecondaryButton(
          label: AppStrings.signupBackToLogin,
          leadingIcon: Icons.arrow_back_rounded,
          onPressed: _controller.isLoading
              ? null
              : () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
