import 'package:flutter/material.dart';

import '../../../../config/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/models/guidance_result.dart';
import '../../../../shared/models/history_entry.dart';
import '../../../../shared/models/scan_result.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../widgets/history_item.dart';

/// Displays previous scans in a scrollable card list.
///
/// In production, replace [_mockHistory] with a repository call
/// (e.g. via a use case / provider).
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<HistoryEntry> entries = _mockHistory;

    return AppScaffold(
      title: AppStrings.historyTitle,
      withPadding: false,
      body: entries.isEmpty
          ? _EmptyState(
              onScan: () => Navigator.of(context)
                  .pushReplacementNamed(AppRoutes.scan),
            )
          : _HistoryList(entries: entries),
    );
  }
}

// ---------------------------------------------------------------------------
// Scrollable list
// ---------------------------------------------------------------------------

class _HistoryList extends StatelessWidget {
  const _HistoryList({required this.entries});

  final List<HistoryEntry> entries;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMedium,
        vertical: AppSizes.paddingMedium,
      ),
      itemCount: entries.length,
      separatorBuilder: (_, __) =>
          const SizedBox(height: AppSizes.paddingMedium),
      itemBuilder: (context, index) {
        final HistoryEntry entry = entries[index];
        return HistoryItem(
          entry: entry,
          onTap: () => Navigator.of(context).pushNamed(
            AppRoutes.guidance,
            arguments: GuidanceResult.fromScanResult(entry.scanResult),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Empty state
// ---------------------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onScan});

  final VoidCallback onScan;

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
            Container(
              width: AppSizes.iconLarge * 3,
              height: AppSizes.iconLarge * 3,
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.border,
                ),
              ),
              child: Icon(
                Icons.history,
                size: AppSizes.iconLarge * 1.5,
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(height: AppSizes.paddingLarge),
            Text(
              AppStrings.historyEmptyTitle,
              style: AppTextStyles.headlineSmall.copyWith(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.paddingSmall),
            Text(
              AppStrings.historyEmptySub,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.paddingXLarge),
            PrimaryButton(
              label: AppStrings.historyStartScanning,
              onPressed: onScan,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mock data — replace with repository call when backend is ready
// ---------------------------------------------------------------------------

final List<HistoryEntry> _mockHistory = [
  HistoryEntry(
    scannedAt: DateTime.now().subtract(const Duration(hours: 2)),
    scanResult: const ScanResult(
      scanId: 'mock-001',
      detectedObjects: [
        DetectedObject(name: 'Kitchen Knife Handle', confidence: 0.95),
      ],
      primaryObject: DetectedObject(name: 'Kitchen Knife Handle', confidence: 0.95),
      guidance:
          'Clean the handle, apply wood glue, clamp overnight and sand smooth.',
    ),
  ),
  HistoryEntry(
    scannedAt: DateTime.now().subtract(const Duration(days: 1)),
    scanResult: const ScanResult(
      scanId: 'mock-002',
      detectedObjects: [
        DetectedObject(name: 'Broken Chair Leg', confidence: 0.81),
      ],
      primaryObject: DetectedObject(name: 'Broken Chair Leg', confidence: 0.81),
      guidance: 'Sand both surfaces, apply strong epoxy, hold for 10 minutes.',
    ),
  ),
  HistoryEntry(
    scannedAt: DateTime.now().subtract(const Duration(days: 3)),
    scanResult: const ScanResult(
      scanId: 'mock-003',
      detectedObjects: [
        DetectedObject(name: 'Cracked Phone Screen', confidence: 0.67),
      ],
      primaryObject: DetectedObject(name: 'Cracked Phone Screen', confidence: 0.67),
    ),
  ),
  HistoryEntry(
    scannedAt: DateTime.now().subtract(const Duration(days: 7)),
    scanResult: const ScanResult(
      scanId: 'mock-004',
      detectedObjects: [
        DetectedObject(name: 'Torn Jacket Zip', confidence: 0.42),
      ],
      primaryObject: DetectedObject(name: 'Torn Jacket Zip', confidence: 0.42),
      guidance: 'Replace the zipper slider using a zipper repair kit.',
    ),
  ),
];
