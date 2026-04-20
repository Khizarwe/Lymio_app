import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../config/dependency_injection/injection_container.dart';
import '../../../../config/routes/app_routes.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/mesh_background.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../widgets/onboarding_indicator.dart';
import '../widgets/onboarding_page.dart';

/// 3-step onboarding flow. Skip or complete to reach login.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  late final AuthRepository _authRepository;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _authRepository = sl<AuthRepository>();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    await _authRepository.setOnboardingCompleted(true);
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  void _onSkip() => _completeOnboarding();

  void _onContinue() {
    if (_currentPage >= AppConstants.onboardingPageCount - 1) {
      _completeOnboarding();
      return;
    }
    _pageController.animateToPage(
      _currentPage + 1,
      duration: Duration(milliseconds: AppConstants.onboardingPageTransitionMs),
      curve: Curves.easeInOutExpo,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      withPadding: false,
      body: MeshBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildSkipButton(),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) =>
                      setState(() => _currentPage = index),
                  physics: const BouncingScrollPhysics(),
                  children: _buildPages(),
                ),
              ),
              _buildBottomSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkipButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingSmall),
      child: Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: _onSkip,
          style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
          child: Text(
            AppStrings.onboardingSkip,
            style: AppTextStyles.labelLarge,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildPages() {
    return [
      OnboardingPage(
        title: AppStrings.onboardingSlide1Title,
        description: AppStrings.onboardingSlide1Description,
        icon: Icons.auto_awesome_rounded,
        accentColor: AppColors.primary,
      ),
      OnboardingPage(
        title: AppStrings.onboardingSlide2Title,
        description: AppStrings.onboardingSlide2Description,
        icon: Icons.security_rounded,
        accentColor: AppColors.accent,
      ),
      OnboardingPage(
        title: AppStrings.onboardingSlide3Title,
        description: AppStrings.onboardingSlide3Description,
        icon: Icons.rocket_launch_rounded,
        accentColor: AppColors.primaryDark,
      ),
    ];
  }

  Widget _buildBottomSection() {
    final bool isLastPage =
        _currentPage >= AppConstants.onboardingPageCount - 1;
    final String buttonLabel = isLastPage
        ? AppStrings.onboardingGetStarted
        : AppStrings.onboardingContinue;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.paddingLarge,
        AppSizes.paddingMedium,
        AppSizes.paddingLarge,
        AppSizes.paddingXLarge,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          OnboardingIndicator(
            pageCount: AppConstants.onboardingPageCount,
            currentIndex: _currentPage,
          ),
          const SizedBox(height: AppSpacing.xxl),
          AnimatedSize(
            duration: 300.ms,
            curve: Curves.easeInOut,
            child: SizedBox(
              width: double.infinity,
              child: PrimaryButton(label: buttonLabel, onPressed: _onContinue),
            ),
          ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1, end: 0),
        ],
      ),
    );
  }
}
