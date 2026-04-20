import 'package:flutter/material.dart';

import '../../../../core/utils/app_sizes.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/widgets/primary_button.dart';

/// Capture and gallery action buttons rendered below the camera preview.
///
/// Pass [isLoading] true while the capture / upload operation is in progress
/// to show a spinner and disable both buttons.
class CaptureControls extends StatelessWidget {
  const CaptureControls({
    super.key,
    required this.onCapture,
    required this.onUploadGallery,
    this.isLoading = false,
  });

  final VoidCallback onCapture;
  final VoidCallback onUploadGallery;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PrimaryButton(
          label: AppStrings.scanCaptureImage,
          onPressed: isLoading ? null : onCapture,
          isLoading: isLoading,
        ),
        SizedBox(height: AppSizes.paddingMedium),
        PrimaryButton(
          label: AppStrings.scanUploadGallery,
          onPressed: isLoading ? null : onUploadGallery,
          isOutlined: true,
        ),
      ],
    );
  }
}
