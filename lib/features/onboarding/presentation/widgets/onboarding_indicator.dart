import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_sizes.dart';

/// Horizontal row of page indicators. Active index is highlighted.
class OnboardingIndicator extends StatelessWidget {
  const OnboardingIndicator({
    super.key,
    required this.pageCount,
    required this.currentIndex,
  });

  final int pageCount;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        pageCount,
        (index) => _IndicatorDot(
          isActive: index == currentIndex,
          isNext: index == currentIndex + 1,
        ),
      ),
    );
  }
}

class _IndicatorDot extends StatelessWidget {
  const _IndicatorDot({
    required this.isActive,
    required this.isNext,
  });

  final bool isActive;
  final bool isNext;

  static const double _dotHeight = AppSizes.paddingXSmall;
  static const double _inactiveWidth = AppSizes.paddingSmall;
  static const double _activeWidth = AppSizes.paddingLarge;

  @override
  Widget build(BuildContext context) {
    final double width = isActive ? _activeWidth : _inactiveWidth;
    final Color color = isActive
        ? AppColors.accent
        : AppColors.accent.withValues(alpha: isNext ? 0.5 : 0.25);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXSmall),
      width: width,
      height: _dotHeight,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
      ),
    );
  }
}
