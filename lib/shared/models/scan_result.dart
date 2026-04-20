/// A single object detected by the CV backend.
class DetectedObject {
  const DetectedObject({
    required this.name,
    required this.confidence,
  });

  /// Human-readable object name, e.g. "Kitchen Knife".
  final String name;

  /// Confidence score in the range [0.0, 1.0].
  final double confidence;

  /// Confidence expressed as a percentage string, e.g. "95%".
  String get confidenceLabel =>
      '${(confidence * 100).toStringAsFixed(0)}%';

  /// Maps confidence to a semantic tier used for badge colouring.
  DetectionConfidence get tier {
    if (confidence >= 0.80) return DetectionConfidence.high;
    if (confidence >= 0.50) return DetectionConfidence.medium;
    return DetectionConfidence.low;
  }

  factory DetectedObject.fromJson(Map<String, dynamic> json) {
    return DetectedObject(
      name: json['name'] as String,
      confidence: (json['confidence'] as num).toDouble(),
    );
  }
}

/// Semantic confidence tiers used for badge colour logic.
enum DetectionConfidence { high, medium, low }

/// Full result payload returned by the CV backend after a scan.
class ScanResult {
  const ScanResult({
    required this.scanId,
    this.imageUrl,
    required this.detectedObjects,
    this.primaryObject,
    this.guidance,
  });

  final String scanId;

  /// Remote URL of the captured/uploaded image.
  final String? imageUrl;

  /// All objects the model detected, ordered by confidence descending.
  final List<DetectedObject> detectedObjects;

  /// The top-ranked detection. Null when nothing was detected.
  final DetectedObject? primaryObject;

  /// Natural-language repair guidance from the backend.
  final String? guidance;

  bool get hasDetection => primaryObject != null;

  factory ScanResult.fromJson(Map<String, dynamic> json) {
    final List<dynamic> raw =
        json['detectedObjects'] as List<dynamic>? ?? [];
    final objects = raw
        .map((e) => DetectedObject.fromJson(e as Map<String, dynamic>))
        .toList();

    DetectedObject? primary;
    if (json['primaryObject'] != null) {
      primary = DetectedObject.fromJson(
          json['primaryObject'] as Map<String, dynamic>);
    }

    return ScanResult(
      scanId: json['scanId'] as String,
      imageUrl: json['imageUrl'] as String?,
      detectedObjects: objects,
      primaryObject: primary,
      guidance: json['guidance'] as String?,
    );
  }
}
