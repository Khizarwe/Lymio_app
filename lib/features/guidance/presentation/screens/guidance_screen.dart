import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/models/guidance_result.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../widgets/repair_step_card.dart';

/// Displays an ordered list of repair steps for a detected object.
///
/// Receives a [GuidanceResult] via route arguments:
/// ```dart
/// Navigator.pushNamed(
///   context,
///   AppRoutes.guidance,
///   arguments: GuidanceResult.fromScanResult(scanResult),
/// );
/// ```
class GuidanceScreen extends StatefulWidget {
  const GuidanceScreen({super.key});

  @override
  State<GuidanceScreen> createState() => _GuidanceScreenState();
}

class _GuidanceScreenState extends State<GuidanceScreen> {
  bool _isCompleted = false;

  void _onMarkCompleted() {
    setState(() => _isCompleted = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppStrings.guidanceCompleted,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final result =
        ModalRoute.of(context)?.settings.arguments as GuidanceResult?;

    if (result == null) {
      return _ErrorFallback(onBack: () => Navigator.of(context).pop());
    }

    return AppScaffold(
      title: '${AppStrings.guidanceTitlePrefix}${result.objectName}',
      withPadding: false,
      body: Column(
        children: [
          Expanded(
            child: result.hasSteps
                ? _StepList(result: result)
                : const _EmptyState(),
          ),
          _BottomBar(
            isCompleted: _isCompleted,
            onMarkCompleted: _isCompleted ? null : _onMarkCompleted,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Steps list
// ---------------------------------------------------------------------------

class _StepList extends StatelessWidget {
  const _StepList({required this.result});

  final GuidanceResult result;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.paddingMedium,
        AppSpacing.md,
        AppSizes.paddingMedium,
        AppSpacing.md,
      ),
      itemCount: result.steps.length,
      itemBuilder: (context, index) {
        final step = result.steps[index];
        final bool isLast = index == result.steps.length - 1;
        return RepairStepCard(step: step, isLast: isLast);
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Empty state
// ---------------------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingXLarge,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.article_outlined,
              size: AppSizes.iconLarge * 2,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: AppSizes.paddingMedium),
            Text(
              AppStrings.guidanceNoSteps,
              style: AppTextStyles.titleMedium.copyWith(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.paddingSmall),
            Text(
              AppStrings.guidanceNoStepsSub,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Sticky bottom bar
// ---------------------------------------------------------------------------

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.isCompleted,
    required this.onMarkCompleted,
  });

  final bool isCompleted;
  final VoidCallback? onMarkCompleted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSizes.paddingMedium,
        AppSpacing.md,
        AppSizes.paddingMedium,
        AppSizes.paddingLarge + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: AnimatedCrossFade(
        duration: const Duration(milliseconds: 300),
        crossFadeState:
            isCompleted ? CrossFadeState.showSecond : CrossFadeState.showFirst,
        firstChild: PrimaryButton(
          label: AppStrings.guidanceMarkCompleted,
          onPressed: onMarkCompleted,
        ),
        secondChild: _CompletedBanner(),
      ),
    );
  }
}

class _CompletedBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.buttonHeightMedium,
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        border: Border.all(
          color: AppColors.success.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            color: AppColors.success,
            size: AppSizes.iconMedium,
          ),
          const SizedBox(width: AppSizes.paddingSmall),
          Text(
            AppStrings.guidanceCompleted,
            style: AppTextStyles.labelLarge.copyWith(
              color: AppColors.success,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Error fallback
// ---------------------------------------------------------------------------

class _ErrorFallback extends StatelessWidget {
  const _ErrorFallback({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: AppStrings.guidanceTitlePrefix,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: AppSizes.iconLarge * 2,
              color: AppColors.error,
            ),
            const SizedBox(height: AppSizes.paddingMedium),
            Text(
              AppStrings.errorGeneric,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSizes.paddingLarge),
            PrimaryButton(
              label: AppStrings.retry,
              isOutlined: true,
              onPressed: onBack,
            ),
          ],
        ),
      ),
    );
  }
}
