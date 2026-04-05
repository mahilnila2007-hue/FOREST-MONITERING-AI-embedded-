class DiseaseDetectionResult {
  DiseaseDetectionResult({
    required this.diseaseName,
    required this.severityLevel,
    required this.recommendation,
    required this.confidence,
    required this.timestamp,
    required this.imagePath,
  });

  final String diseaseName;
  final String severityLevel;
  final String recommendation;
  final double confidence;
  final DateTime timestamp;
  final String imagePath;

  Map<String, dynamic> toMap() => {
    'diseaseName': diseaseName,
    'severityLevel': severityLevel,
    'recommendation': recommendation,
    'confidence': confidence,
    'timestamp': timestamp.toIso8601String(),
    'imagePath': imagePath,
  };

  factory DiseaseDetectionResult.fromMap(Map<String, dynamic> map) {
    return DiseaseDetectionResult(
      diseaseName: map['diseaseName']?.toString() ?? 'Unknown',
      severityLevel: map['severityLevel']?.toString() ?? 'Healthy',
      recommendation: map['recommendation']?.toString() ?? 'No action needed',
      confidence: (map['confidence'] as num?)?.toDouble() ?? 0.0,
      timestamp:
          DateTime.tryParse(map['timestamp']?.toString() ?? '') ??
          DateTime.now(),
      imagePath: map['imagePath']?.toString() ?? '',
    );
  }
}
