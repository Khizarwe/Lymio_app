import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/primary_button.dart';

/// Card-based sign-up form.
class SignupForm extends StatefulWidget {
  const SignupForm({
    super.key,
    required this.onSubmit,
    required this.isLoading,
  });

  /// Invoked with validated (firstName, lastName, email, password) on successful submission.
  final void Function(
    String firstName,
    String lastName,
    String email,
    String password,
  )
  onSubmit;

  /// Disables all inputs and the submit trigger while `true`.
  final bool isLoading;

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSubmit(
      _firstNameController.text.trim(),
      _lastNameController.text.trim(),
      _emailController.text.trim(),
      _passwordController.text,
    );
  }

  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // First Name
          AppTextField(
            controller: _firstNameController,
            label: 'First Name',
            hint: 'John',
            prefixIcon: Icons.person_outline_rounded,
            textInputAction: TextInputAction.next,
            enabled: !widget.isLoading,
            validator: (v) => Validators.required(v, 'First name'),
          ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),
          const SizedBox(height: AppSpacing.md),

          // Last Name
          AppTextField(
            controller: _lastNameController,
            label: 'Last Name',
            hint: 'Doe',
            prefixIcon: Icons.person_outline_rounded,
            textInputAction: TextInputAction.next,
            enabled: !widget.isLoading,
            validator: (v) => Validators.required(v, 'Last name'),
          ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1),
          const SizedBox(height: AppSpacing.md),

          // Email
          AppTextField(
            controller: _emailController,
            label: AppStrings.loginEmailLabel,
            hint: AppStrings.loginEmailHint,
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            enabled: !widget.isLoading,
            validator: Validators.email,
          ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1),
          const SizedBox(height: AppSpacing.md),

          // Password
          AppTextField(
            controller: _passwordController,
            label: AppStrings.loginPasswordLabel,
            hint: AppStrings.loginPasswordHint,
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: _obscurePassword,
            suffixIcon: _obscurePassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            onSuffixTap: () =>
                setState(() => _obscurePassword = !_obscurePassword),
            textInputAction: TextInputAction.next,
            enabled: !widget.isLoading,
            validator: Validators.password,
          ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.1),
          const SizedBox(height: AppSpacing.md),

          // Confirm Password
          AppTextField(
            controller: _confirmController,
            label: AppStrings.signupConfirmPasswordLabel,
            hint: AppStrings.signupConfirmPasswordHint,
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: _obscureConfirm,
            suffixIcon: _obscureConfirm
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            onSuffixTap: () =>
                setState(() => _obscureConfirm = !_obscureConfirm),
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submit(),
            enabled: !widget.isLoading,
            validator: (v) {
              if (v == null || v.isEmpty) {
                return 'Please confirm your password';
              }
              if (v != _passwordController.text) {
                return AppStrings.signupPasswordMismatch;
              }
              return null;
            },
          ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.1),
          const SizedBox(height: AppSpacing.xl),

          // Submit button
          PrimaryButton(
            label: AppStrings.signupButton,
            onPressed: _submit,
            isLoading: widget.isLoading,
          ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.1),
          const SizedBox(height: AppSpacing.xl),
          const _SocialLoginSection().animate().fadeIn(delay: 1.1.seconds),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private widgets
// ---------------------------------------------------------------------------

class _SocialLoginSection extends StatelessWidget {
  const _SocialLoginSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(
                'Or sign up with',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialButton(icon: Icons.g_mobiledata, onTap: () {}),
            const SizedBox(width: AppSpacing.lg),
            _SocialButton(icon: Icons.apple, onTap: () {}),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _SocialButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.backgroundElevated,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border.withValues(alpha: 0.5)),
        ),
        child: Icon(icon, color: AppColors.textPrimary, size: 28),
      ),
    );
  }
}
