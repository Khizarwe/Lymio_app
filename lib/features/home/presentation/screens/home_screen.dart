import 'package:flutter/material.dart';

import '../../../../config/dependency_injection/injection_container.dart';
import '../../../../config/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../widgets/quick_action_grid.dart';
import '../widgets/scan_card.dart';

/// Main home screen — clean, minimal dark-mode dashboard.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _userName = '';

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final authRepo = sl<AuthRepository>();
    final firstName = await authRepo.getUserFirstName();
    if (mounted && firstName != null && firstName.isNotEmpty) {
      setState(() => _userName = firstName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      withPadding: false,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.paddingLarge,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _buildHeader(),
              const SizedBox(height: 32),
              Text(
                'Quick Actions',
                style: AppTextStyles.labelLarge.copyWith(
                  color: AppColors.textTertiary,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 16),
              QuickActionGrid(items: _quickActions(context)),
              const SizedBox(height: 32),
              ScanCard(
                title: AppStrings.homeScanCardTitle,
                subtitle: AppStrings.homeScanCardSubtitle,
                onTap: () => Navigator.of(context).pushNamed(AppRoutes.scan),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final initial = _userName.isNotEmpty ? _userName[0].toUpperCase() : 'U';
    final displayName = _userName.isNotEmpty ? _userName : 'User';

    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: AppColors.surfaceVariant,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              initial,
              style: AppTextStyles.titleMedium.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.homeGreeting,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                displayName,
                style: AppTextStyles.titleLarge.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.notifications_none_rounded,
            color: AppColors.textSecondary,
            size: 24,
          ),
        ),
      ],
    );
  }

  List<QuickActionItem> _quickActions(BuildContext context) {
    return [
      QuickActionItem(
        label: AppStrings.homeScanItem,
        icon: Icons.document_scanner_rounded,
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.scan),
      ),
      QuickActionItem(
        label: AppStrings.homeRepairHistory,
        icon: Icons.history_rounded,
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.history),
      ),
      QuickActionItem(
        label: AppStrings.homeSavedGuides,
        icon: Icons.bookmark_rounded,
        onTap: () {},
      ),
      QuickActionItem(
        label: AppStrings.homeSettings,
        icon: Icons.settings_rounded,
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.settings),
      ),
    ];
  }
}
