import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';

/// Camera viewfinder widget.
///
/// Renders the live camera feed when [child] is provided (real camera plugin),
/// or a styled placeholder when [child] is null. The viewfinder overlay —
/// the corner brackets and hint text — is always rendered on top.
class CameraPreviewWidget extends StatelessWidget {
  const CameraPreviewWidget({
    super.key,
    this.child,
  });

  /// Optional live camera widget (e.g. from `camera` package).
  /// When null the placeholder is shown instead.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: _kAspectRatio,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
          border: Border.all(
            color: AppColors.border,
            width: 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            child ?? const _PlaceholderContent(),
            const _ViewfinderOverlay(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private helpers
// ---------------------------------------------------------------------------

const double _kAspectRatio = 3 / 4;

/// Placeholder shown when no live camera widget is available.
class _PlaceholderContent extends StatelessWidget {
  const _PlaceholderContent();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surface,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.camera_alt_outlined,
            size: AppSizes.iconLarge * 2.5,
            color: AppColors.textTertiary,
          ),
          SizedBox(height: AppSizes.paddingMedium),
          Text(
            AppStrings.scanCameraComingSoon,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textTertiary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Viewfinder corner-bracket overlay drawn on top of the camera feed.
class _ViewfinderOverlay extends StatelessWidget {
  const _ViewfinderOverlay();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.paddingLarge),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Corner(corner: _CornerPosition.topLeft),
              _Corner(corner: _CornerPosition.topRight),
            ],
          ),
          _buildScanHintBadge(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Corner(corner: _CornerPosition.bottomLeft),
              _Corner(corner: _CornerPosition.bottomRight),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScanHintBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMedium,
        vertical: AppSizes.paddingSmall,
      ),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Text(
        AppStrings.scanCameraHint,
        style: AppTextStyles.labelMedium.copyWith(
          color: AppColors.textSecondary,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

enum _CornerPosition { topLeft, topRight, bottomLeft, bottomRight }

/// A single L-shaped viewfinder corner bracket.
class _Corner extends StatelessWidget {
  const _Corner({required this.corner});

  final _CornerPosition corner;

  static const double _lineLength = 20.0;
  static const double _lineThickness = 2.5;

  @override
  Widget build(BuildContext context) {
    final bool isLeft =
        corner == _CornerPosition.topLeft || corner == _CornerPosition.bottomLeft;
    final bool isTop =
        corner == _CornerPosition.topLeft || corner == _CornerPosition.topRight;

    return SizedBox(
      width: _lineLength,
      height: _lineLength,
      child: Stack(
        children: [
          Positioned(
            top: isTop ? 0 : null,
            bottom: isTop ? null : 0,
            left: isLeft ? 0 : null,
            right: isLeft ? null : 0,
            child: Container(
              width: _lineLength,
              height: _lineThickness,
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
              ),
            ),
          ),
          Positioned(
            top: isTop ? 0 : null,
            bottom: isTop ? null : 0,
            left: isLeft ? 0 : null,
            right: isLeft ? null : 0,
            child: Container(
              width: _lineThickness,
              height: _lineLength,
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
