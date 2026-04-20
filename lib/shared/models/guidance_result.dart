import 'scan_result.dart';

/// A single step in a repair guide.
class RepairStep {
  const RepairStep({
    required this.stepNumber,
    required this.title,
    required this.description,
    this.imageUrl,
  });

  final int stepNumber;
  final String title;
  final String description;

  /// Optional remote image that illustrates this step.
  final String? imageUrl;

  factory RepairStep.fromJson(Map<String, dynamic> json) {
    return RepairStep(
      stepNumber: json['stepNumber'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String?,
    );
  }
}

/// Full repair guidance payload returned by the backend.
class GuidanceResult {
  const GuidanceResult({
    required this.objectName,
    required this.steps,
    this.scanId,
  });

  /// Title of the object being repaired, e.g. "Kitchen Knife Handle".
  final String objectName;

  /// Ordered list of repair steps.
  final List<RepairStep> steps;

  /// Reference back to the originating scan, if available.
  final String? scanId;

  bool get hasSteps => steps.isNotEmpty;

  factory GuidanceResult.fromJson(Map<String, dynamic> json) {
    final raw = json['steps'] as List<dynamic>? ?? [];
    return GuidanceResult(
      objectName: json['objectName'] as String,
      steps: raw
          .map((e) => RepairStep.fromJson(e as Map<String, dynamic>))
          .toList(),
      scanId: json['scanId'] as String?,
    );
  }

  /// Constructs a [GuidanceResult] from a [ScanResult].
  ///
  /// Uses the `guidance` string as a single descriptive step when structured
  /// steps are not yet available (e.g. before the guidance endpoint is called).
  factory GuidanceResult.fromScanResult(ScanResult result) {
    final List<RepairStep> steps = result.guidance != null
        ? [
            RepairStep(
              stepNumber: 1,
              title: 'Repair Instructions',
              description: result.guidance!,
            ),
          ]
        : const [];

    return GuidanceResult(
      objectName: result.primaryObject?.name ?? 'Unknown Object',
      steps: steps,
      scanId: result.scanId,
    );
  }
}
