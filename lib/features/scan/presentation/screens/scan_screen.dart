import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../widgets/camera_preview_placeholder.dart';
import '../widgets/capture_controls.dart';

/// Scan screen — capture or pick an image to send to the CV backend.
///
/// [_isLoading] guards both buttons while an async operation is running.
/// Swap [CameraPreviewWidget]'s [child] with the real camera plugin widget
/// (e.g. `CameraPreview` from the `camera` package) when integrating.
class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  bool _isLoading = false;

  Future<void> _onCapture() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);
    try {
      // TODO: Integrate camera capture → send to CV service
      await Future.delayed(const Duration(milliseconds: 500));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _onUploadGallery() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);
    try {
      // TODO: Integrate image_picker → send to CV service
      await Future.delayed(const Duration(milliseconds: 500));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: AppStrings.scanTitle,
      body: Column(
        children: [
          SizedBox(height: AppSpacing.sm),
          Expanded(
            child: CameraPreviewWidget(),
          ),
          SizedBox(height: AppSpacing.lg),
          CaptureControls(
            onCapture: _onCapture,
            onUploadGallery: _onUploadGallery,
            isLoading: _isLoading,
          ),
          SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }
}
