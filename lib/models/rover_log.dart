class RoverLog {
  RoverLog({
    required this.action,
    required this.details,
    required this.timestamp,
  });

  final String action;
  final String details;
  final DateTime timestamp;

  Map<String, dynamic> toMap() => {
    'action': action,
    'details': details,
    'timestamp': timestamp.toIso8601String(),
  };

  factory RoverLog.fromMap(Map<String, dynamic> map) {
    return RoverLog(
      action: map['action']?.toString() ?? 'Move',
      details: map['details']?.toString() ?? '',
      timestamp:
          DateTime.tryParse(map['timestamp']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}
