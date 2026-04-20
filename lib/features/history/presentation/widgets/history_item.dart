import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../shared/models/history_entry.dart';
import '../../../../shared/models/scan_result.dart';

/// Card row for a single scan history entry.
///
/// Shows thumbnail, object name, relative scan date and confidence badge.
/// Triggers [onTap] when pressed — animated scale on press.
class HistoryItem extends StatefulWidget {
  const HistoryItem({
    super.key,
    required this.entry,
    required this.onTap,
  });

  final HistoryEntry entry;
  final VoidCallback onTap;

  @override
  State<HistoryItem> createState() => _HistoryItemState();
}

class _HistoryItemState extends State<HistoryItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final HistoryEntry e = widget.entry;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        child: Container(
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
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMedium),
            child: Row(
              children: [
                _Thumbnail(imageUrl: e.imageUrl),
                const SizedBox(width: AppSizes.paddingMedium),
                Expanded(
                  child: _ItemDetails(entry: e),
                ),
                const SizedBox(width: AppSizes.paddingSmall),
                Icon(
                  Icons.chevron_right,
                  size: AppSizes.iconMedium,
                  color: AppColors.textTertiary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Thumbnail
// ---------------------------------------------------------------------------

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({this.imageUrl});

  final String? imageUrl;

  static const double _size = 64.0;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      child: SizedBox(
        width: _size,
        height: _size,
        child: imageUrl != null
            ? Image.network(
                imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const _ThumbnailFallback(),
                loadingBuilder: (_, child, progress) {
                  if (progress == null) return child;
                  return const _ThumbnailLoading();
                },
              )
            : const _ThumbnailFallback(),
      ),
    );
  }
}

class _ThumbnailFallback extends StatelessWidget {
  const _ThumbnailFallback();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surfaceVariant,
      child: Center(
        child: Icon(
          Icons.image_outlined,
          size: AppSizes.iconMedium,
          color: AppColors.textTertiary,
        ),
      ),
    );
  }
}

class _ThumbnailLoading extends StatelessWidget {
  const _ThumbnailLoading();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.surfaceVariant,
      child: Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.accent,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Text details: name, date, confidence badge
// ---------------------------------------------------------------------------

class _ItemDetails extends StatelessWidget {
  const _ItemDetails({required this.entry});

  final HistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          entry.objectName,
          style: AppTextStyles.titleMedium.copyWith(
            color: AppColors.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppSizes.paddingXSmall),
        Text(
          DateFormatter.relative(entry.scannedAt),
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: AppSizes.paddingSmall),
        _ConfidenceChip(
          label: entry.confidenceLabel,
          tier: entry.confidenceTier,
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Confidence chip
// ---------------------------------------------------------------------------

class _ConfidenceChip extends StatelessWidget {
  const _ConfidenceChip({
    required this.label,
    required this.tier,
  });

  final String label;
  final DetectionConfidence? tier;

  @override
  Widget build(BuildContext context) {
    final Color color = _colorForTier(tier);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingSmall,
        vertical: 3.0,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${AppStrings.historyConfidenceLabel}: ',
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  static Color _colorForTier(DetectionConfidence? tier) {
    switch (tier) {
      case DetectionConfidence.high:
        return AppColors.success;
      case DetectionConfidence.medium:
        return AppColors.warning;
      case DetectionConfidence.low:
        return AppColors.error;
      case null:
        return AppColors.textTertiary;
    }
  }
}
