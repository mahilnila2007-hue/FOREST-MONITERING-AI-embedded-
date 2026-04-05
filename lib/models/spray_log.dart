class SprayLog {
  SprayLog({
    required this.title,
    required this.message,
    required this.timestamp,
    this.isSuccess = true,
  });

  final String title;
  final String message;
  final DateTime timestamp;
  final bool isSuccess;

  Map<String, dynamic> toMap() => {
    'title': title,
    'message': message,
    'timestamp': timestamp.toIso8601String(),
    'isSuccess': isSuccess,
  };

  factory SprayLog.fromMap(Map<String, dynamic> map) {
    return SprayLog(
      title: map['title']?.toString() ?? 'Log',
      message: map['message']?.toString() ?? '',
      timestamp:
          DateTime.tryParse(map['timestamp']?.toString() ?? '') ??
          DateTime.now(),
      isSuccess: map['isSuccess'] as bool? ?? true,
    );
  }
}
