import 'package:flutter/material.dart';

import '../../../../config/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/models/guidance_result.dart';
import '../../../../shared/models/scan_result.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../widgets/detection_card.dart';

/// Displays the CV backend result for a completed scan.
///
/// Receives a [ScanResult] via [ModalRoute.of] arguments:
/// ```dart
/// Navigator.pushNamed(
///   context,
///   AppRoutes.scanResult,
///   arguments: scanResult,
/// );
/// ```
class ScanResultScreen extends StatelessWidget {
  const ScanResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result =
        ModalRoute.of(context)?.settings.arguments as ScanResult?;

    if (result == null) {
      return _ErrorFallback(onBack: () => Navigator.of(context).pop());
    }

    return AppScaffold(
      title: AppStrings.scanResultTitle,
      withPadding: false,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMedium,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: AppSpacing.md),
                  _ImagePreview(imageUrl: result.imageUrl),
                  SizedBox(height: AppSpacing.lg),
                  DetectionCard(object: result.primaryObject),
                  SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          ),
          _BottomActions(result: result),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Image preview
// ---------------------------------------------------------------------------

class _ImagePreview extends StatelessWidget {
  const _ImagePreview({this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
          border: Border.all(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: imageUrl != null
            ? Image.network(
                imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const _ImageFallback(),
                loadingBuilder: (_, child, progress) {
                  if (progress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.accent,
                      strokeWidth: 2,
                    ),
                  );
                },
              )
            : const _ImageFallback(),
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surface,
      child: Center(
        child: Icon(
          Icons.image_outlined,
          size: AppSizes.iconLarge * 2,
          color: AppColors.textTertiary,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom action buttons — sticky at the bottom
// ---------------------------------------------------------------------------

class _BottomActions extends StatelessWidget {
  const _BottomActions({required this.result});

  final ScanResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSizes.paddingMedium,
        AppSpacing.md,
        AppSizes.paddingMedium,
        AppSizes.paddingLarge +
            MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(
          top: BorderSide(color: AppColors.divider),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (result.hasDetection)
            PrimaryButton(
              label: AppStrings.scanResultViewGuide,
              onPressed: () => Navigator.of(context).pushNamed(
                AppRoutes.guidance,
                arguments: GuidanceResult.fromScanResult(result),
              ),
            ),
          if (result.hasDetection) SizedBox(height: AppSpacing.sm),
          PrimaryButton(
            label: AppStrings.scanResultScanAgain,
            isOutlined: true,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Fallback when arguments are missing (defensive)
// ---------------------------------------------------------------------------

class _ErrorFallback extends StatelessWidget {
  const _ErrorFallback({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: AppStrings.scanResultTitle,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: AppSizes.iconLarge * 2,
              color: AppColors.error,
            ),
            SizedBox(height: AppSizes.paddingMedium),
            Text(
              AppStrings.errorGeneric,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            SizedBox(height: AppSizes.paddingLarge),
            PrimaryButton(
              label: AppStrings.scanResultScanAgain,
              isOutlined: true,
              onPressed: onBack,
            ),
          ],
        ),
      ),
    );
  }
}
