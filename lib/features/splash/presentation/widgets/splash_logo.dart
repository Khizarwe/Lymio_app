import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_sizes.dart';

/// App logo widget for the Splash screen.
///
/// Renders the branded icon inside a glowing, rounded container.
/// Animation is intentionally left to the parent so this widget stays
/// stateless and fully reusable.
class SplashLogo extends StatelessWidget {
  const SplashLogo({
    super.key,
    this.size = _defaultSize,
  });

  final double size;

  static const double _defaultSize = 112.0;

  @override
  Widget build(BuildContext context) {
    final double iconSize = size * 0.50;
    final double glowSize = size * 1.35;

    return SizedBox(
      width: glowSize,
      height: glowSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _GlowRing(size: glowSize),
          _LogoContainer(size: size, iconSize: iconSize),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private sub-widgets
// ---------------------------------------------------------------------------

class _GlowRing extends StatelessWidget {
  const _GlowRing({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            AppColors.accent.withValues(alpha: 0.18),
            AppColors.accent.withValues(alpha: 0.06),
            Colors.transparent,
          ],
          stops: const [0.0, 0.55, 1.0],
        ),
      ),
    );
  }
}

class _LogoContainer extends StatelessWidget {
  const _LogoContainer({
    required this.size,
    required this.iconSize,
  });

  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusXLarge),
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.25),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.15),
            blurRadius: 32,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.6),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        Icons.build_circle_outlined,
        size: iconSize,
        color: AppColors.accent,
      ),
    );
  }
}
