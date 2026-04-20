import 'scan_result.dart';

/// A past scan record — a [ScanResult] enriched with the time it was captured.
class HistoryEntry {
  const HistoryEntry({
    required this.scanResult,
    required this.scannedAt,
  });

  final ScanResult scanResult;
  final DateTime scannedAt;

  // ---------------------------------------------------------------------------
  // Convenience getters — avoids null-drilling in widgets
  // ---------------------------------------------------------------------------

  String get objectName =>
      scanResult.primaryObject?.name ?? 'Unknown Object';

  String? get imageUrl => scanResult.imageUrl;

  /// Confidence in [0.0, 1.0] or null when no detection was made.
  double? get confidence => scanResult.primaryObject?.confidence;

  /// Formatted percentage string, e.g. "95%", or "--" when absent.
  String get confidenceLabel =>
      scanResult.primaryObject?.confidenceLabel ?? '--';

  DetectionConfidence? get confidenceTier =>
      scanResult.primaryObject?.tier;

  factory HistoryEntry.fromJson(Map<String, dynamic> json) {
    return HistoryEntry(
      scanResult:
          ScanResult.fromJson(json['scanResult'] as Map<String, dynamic>),
      scannedAt: DateTime.parse(json['scannedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'scannedAt': scannedAt.toIso8601String(),
        // ScanResult serialisation added when backend is integrated
      };
}
