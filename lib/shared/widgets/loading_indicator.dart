import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/app_sizes.dart';

/// Reusable loading indicator. Size and color from theme/utils.
enum LoadingIndicatorSize {
  small,
  medium,
  large,
}

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({
    super.key,
    this.size = LoadingIndicatorSize.medium,
  });

  final LoadingIndicatorSize size;

  static double _sizeValue(LoadingIndicatorSize size) {
    switch (size) {
      case LoadingIndicatorSize.small:
        return AppSizes.iconMedium;
      case LoadingIndicatorSize.medium:
        return 40.0;
      case LoadingIndicatorSize.large:
        return AppSizes.iconLarge * 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _sizeValue(size),
      height: _sizeValue(size),
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
      ),
    );
  }
}
