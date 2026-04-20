import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/models/scan_result.dart';

/// Card that displays the primary detection result:
/// object name, confidence percentage and a colour-coded badge.
///
/// Shows a "no detection" state when [object] is null.
class DetectionCard extends StatelessWidget {
  const DetectionCard({
    super.key,
    required this.object,
  });

  /// Null triggers the empty/no-detection state.
  final DetectedObject? object;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.4),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: object != null ? _DetectionContent(object: object!) : const _EmptyState(),
    );
  }
}

// ---------------------------------------------------------------------------
// Detected state
// ---------------------------------------------------------------------------

class _DetectionContent extends StatelessWidget {
  const _DetectionContent({required this.object});

  final DetectedObject object;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRow(
            context,
            label: AppStrings.scanResultDetectedLabel,
            value: object.name,
            trailing: _ConfidenceBadge(tier: object.tier),
          ),
          const _Divider(),
          _buildRow(
            context,
            label: AppStrings.scanResultConfidenceLabel,
            value: object.confidenceLabel,
            trailing: _ConfidenceBar(confidence: object.confidence),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(
    BuildContext context, {
    required String label,
    required String value,
    Widget? trailing,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.textTertiary,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: AppSizes.paddingXSmall),
              Text(
                value,
                style: AppTextStyles.headlineSmall.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          SizedBox(width: AppSizes.paddingMedium),
          trailing,
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Empty / no-detection state
// ---------------------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingLarge,
        vertical: AppSizes.paddingXLarge,
      ),
      child: Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            size: AppSizes.iconLarge * 2,
            color: AppColors.textTertiary,
          ),
          SizedBox(height: AppSizes.paddingMedium),
          Text(
            AppStrings.scanResultNoDetection,
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSizes.paddingSmall),
          Text(
            AppStrings.scanResultNoDetectionSub,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Confidence badge (High / Medium / Low pill)
// ---------------------------------------------------------------------------

class _ConfidenceBadge extends StatelessWidget {
  const _ConfidenceBadge({required this.tier});

  final DetectionConfidence tier;

  @override
  Widget build(BuildContext context) {
    final Color color = _colorForTier(tier);
    final String label = _labelForTier(tier);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingSmall,
        vertical: AppSizes.paddingXSmall,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: AppSizes.paddingXSmall),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  static Color _colorForTier(DetectionConfidence tier) {
    switch (tier) {
      case DetectionConfidence.high:
        return AppColors.success;
      case DetectionConfidence.medium:
        return AppColors.warning;
      case DetectionConfidence.low:
        return AppColors.error;
    }
  }

  static String _labelForTier(DetectionConfidence tier) {
    switch (tier) {
      case DetectionConfidence.high:
        return AppStrings.scanResultBadgeHigh;
      case DetectionConfidence.medium:
        return AppStrings.scanResultBadgeMedium;
      case DetectionConfidence.low:
        return AppStrings.scanResultBadgeLow;
    }
  }
}

// ---------------------------------------------------------------------------
// Thin horizontal progress bar for confidence
// ---------------------------------------------------------------------------

class _ConfidenceBar extends StatelessWidget {
  const _ConfidenceBar({required this.confidence});

  final double confidence;

  static const double _barWidth = 80.0;
  static const double _barHeight = 6.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _barWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
            child: LinearProgressIndicator(
              value: confidence,
              minHeight: _barHeight,
              backgroundColor: AppColors.surfaceVariant,
              valueColor: AlwaysStoppedAnimation<Color>(
                _barColor(confidence),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Color _barColor(double v) {
    if (v >= 0.80) return AppColors.success;
    if (v >= 0.50) return AppColors.warning;
    return AppColors.error;
  }
}

// ---------------------------------------------------------------------------
// Thin divider between card rows
// ---------------------------------------------------------------------------

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.paddingMedium),
      child: Divider(
        color: AppColors.divider,
        thickness: 1,
        height: 1,
      ),
    );
  }
}
