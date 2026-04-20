import 'package:flutter/material.dart';

import '../../../../config/dependency_injection/injection_container.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';

import '../../../../config/routes/app_routes.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/widgets/app_scaffold.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final AuthController _authController;

  // Dark mode is always true for now; wire to a theme notifier when ready.
  bool _darkMode = true;

  @override
  void initState() {
    super.initState();
    _authController = sl<AuthController>();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: AppStrings.settingsTitle,
      withPadding: false,
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingMedium,
          vertical: AppSizes.paddingMedium,
        ),
        children: [
          _ProfileHeader(),
          const SizedBox(height: AppSpacing.lg),
          _SettingsSection(
            label: AppStrings.settingsSectionAccount,
            children: [
              _SettingsTile(
                icon: Icons.person_outline,
                label: AppStrings.settingsProfile,
                onTap: () {},
              ),
              const _SectionDivider(),
              _SettingsTile(
                icon: Icons.logout,
                label: AppStrings.settingsLogout,
                labelColor: AppColors.error,
                iconColor: AppColors.error,
                showChevron: false,
                onTap: () => _showLogoutDialog(context),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _SettingsSection(
            label: AppStrings.settingsSectionApp,
            children: [
              _SettingsToggleTile(
                icon: Icons.dark_mode_outlined,
                label: AppStrings.settingsDarkMode,
                subtitle: AppStrings.settingsDarkModeSub,
                value: _darkMode,
                onChanged: (v) => setState(() => _darkMode = v),
              ),
              const _SectionDivider(),
              _SettingsTile(
                icon: Icons.info_outline,
                label: AppStrings.settingsAppVersion,
                trailing: Text(
                  '${AppConstants.appVersion} (${AppConstants.appBuildNumber})',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
                showChevron: false,
                onTap: null,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _SettingsSection(
            label: AppStrings.settingsSectionSupport,
            children: [
              _SettingsTile(
                icon: Icons.help_outline,
                label: AppStrings.settingsHelp,
                onTap: () {},
              ),
              const _SectionDivider(),
              _SettingsTile(
                icon: Icons.flag_outlined,
                label: AppStrings.settingsReportIssue,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          _AppFooter(),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }

  Future<void> _showLogoutDialog(BuildContext context) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
          side: const BorderSide(color: AppColors.border),
        ),
        title: Text(
          AppStrings.settingsLogoutConfirmTitle,
          style: AppTextStyles.headlineSmall,
        ),
        content: Text(
          AppStrings.settingsLogoutConfirmBody,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              AppStrings.cancel,
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              AppStrings.settingsLogout,
              style: AppTextStyles.labelLarge.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await _authController.logout();
      if (context.mounted) {
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
      }
    }
  }
}

// ---------------------------------------------------------------------------
// Profile header
// ---------------------------------------------------------------------------

class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          _Avatar(),
          const SizedBox(width: AppSizes.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Name',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSizes.paddingXSmall),
                Text(
                  'your@email.com',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right,
            size: AppSizes.iconMedium,
            color: AppColors.textTertiary,
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: const Icon(
        Icons.person_outline,
        size: AppSizes.iconMedium,
        color: AppColors.accent,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Section container
// ---------------------------------------------------------------------------

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.label, required this.children});

  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: AppSizes.paddingSmall,
            bottom: AppSizes.paddingSmall,
          ),
          child: Text(
            label.toUpperCase(),
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textTertiary,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Standard tile
// ---------------------------------------------------------------------------

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.label,
    this.labelColor,
    this.iconColor,
    this.trailing,
    this.showChevron = true,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final Color? labelColor;
  final Color? iconColor;
  final Widget? trailing;
  final bool showChevron;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color resolvedIconColor = iconColor ?? AppColors.accent;
    final Color resolvedLabelColor = labelColor ?? AppColors.textPrimary;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMedium,
        vertical: AppSizes.paddingXSmall,
      ),
      leading: _IconBox(icon: icon, color: resolvedIconColor),
      title: Text(
        label,
        style: AppTextStyles.bodyLarge.copyWith(color: resolvedLabelColor),
      ),
      trailing:
          trailing ??
          (showChevron
              ? Icon(
                  Icons.chevron_right,
                  size: AppSizes.iconMedium,
                  color: AppColors.textTertiary,
                )
              : null),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Toggle tile
// ---------------------------------------------------------------------------

class _SettingsToggleTile extends StatelessWidget {
  const _SettingsToggleTile({
    required this.icon,
    required this.label,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMedium,
        vertical: AppSizes.paddingXSmall,
      ),
      leading: _IconBox(icon: icon, color: AppColors.accent),
      title: Text(
        label,
        style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textPrimary),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textTertiary,
              ),
            )
          : null,
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.accent,
        activeTrackColor: AppColors.accent.withValues(alpha: 0.25),
        inactiveThumbColor: AppColors.textTertiary,
        inactiveTrackColor: AppColors.surfaceVariant,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

class _IconBox extends StatelessWidget {
  const _IconBox({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
      ),
      child: Icon(icon, size: AppSizes.iconSmall, color: color),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      color: AppColors.divider,
      indent: AppSizes.paddingMedium + 36 + AppSizes.paddingMedium,
      endIndent: AppSizes.paddingMedium,
    );
  }
}

class _AppFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          AppStrings.appName,
          style: AppTextStyles.labelMedium.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: AppSizes.paddingXSmall),
        Text(
          'v${AppConstants.appVersion}',
          style: AppTextStyles.labelSmall.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
      ],
    );
  }
}
