import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/models/guidance_result.dart';

/// Card that renders a single [RepairStep]: step badge, title, description
/// and an optional image placeholder.
class RepairStepCard extends StatelessWidget {
  const RepairStepCard({
    super.key,
    required this.step,
    this.isLast = false,
  });

  final RepairStep step;

  /// When true the vertical connector below this card is hidden.
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _StepIndicatorColumn(
            stepNumber: step.stepNumber,
            isLast: isLast,
          ),
          const SizedBox(width: AppSizes.paddingMedium),
          Expanded(
            child: _CardContent(step: step),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Left column: badge + vertical connector
// ---------------------------------------------------------------------------

class _StepIndicatorColumn extends StatelessWidget {
  const _StepIndicatorColumn({
    required this.stepNumber,
    required this.isLast,
  });

  final int stepNumber;
  final bool isLast;

  static const double _badgeSize = 36.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _StepBadge(stepNumber: stepNumber, size: _badgeSize),
        if (!isLast)
          Expanded(
            child: Container(
              width: 2,
              margin: const EdgeInsets.symmetric(
                vertical: AppSizes.paddingXSmall,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.accent.withValues(alpha: 0.4),
                    AppColors.accent.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
              ),
            ),
          ),
      ],
    );
  }
}

class _StepBadge extends StatelessWidget {
  const _StepBadge({required this.stepNumber, required this.size});

  final int stepNumber;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.6),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.15),
            blurRadius: 8,
          ),
        ],
      ),
      child: Center(
        child: Text(
          '$stepNumber',
          style: AppTextStyles.labelLarge.copyWith(
            color: AppColors.accent,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Card content: title, description, optional image
// ---------------------------------------------------------------------------

class _CardContent extends StatelessWidget {
  const _CardContent({required this.step});

  final RepairStep step;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingLarge),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (step.imageUrl != null) _StepImage(imageUrl: step.imageUrl!),
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${AppStrings.guidanceStepLabel} ${step.stepNumber}',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.accent,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: AppSizes.paddingXSmall),
                Text(
                  step.title,
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSizes.paddingSmall),
                Text(
                  step.description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Rendered when a step has an [imageUrl].
class _StepImage extends StatelessWidget {
  const _StepImage({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppSizes.radiusLarge),
      ),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _ImageFallback(),
          loadingBuilder: (_, child, progress) {
            if (progress == null) return child;
            return const ColoredBox(
              color: AppColors.surfaceVariant,
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColors.accent,
                  strokeWidth: 2,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surfaceVariant,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.image_outlined,
            size: AppSizes.iconLarge,
            color: AppColors.textTertiary,
          ),
          const SizedBox(height: AppSizes.paddingXSmall),
          Text(
            AppStrings.guidanceStepImagePlaceholder,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
