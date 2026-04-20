import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../shared/widgets/glass_card.dart';

class HealthyInsightsRow extends StatelessWidget {
  const HealthyInsightsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingLarge),
      child: Row(
        children: [
          _buildInsightCard(
            label: 'Scans Today',
            value: '12',
            icon: Icons.qr_code_scanner_rounded,
            color: AppColors.accent,
          ),
          const SizedBox(width: AppSizes.paddingMedium),
          _buildInsightCard(
            label: 'Items Fixed',
            value: '45',
            icon: Icons.check_circle_outline_rounded,
            color: AppColors.success,
          ),
          const SizedBox(width: AppSizes.paddingMedium),
          _buildInsightCard(
            label: 'Planet Saved',
            value: '8.2kg', // Co2 reduction or similar
            icon: Icons.public_rounded,
            color: Colors.blueAccent,
          ),
        ],
      ),
    );
  }

  Widget _buildInsightCard({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingLarge,
        vertical: AppSizes.paddingMedium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: AppTextStyles.headlineMedium.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
