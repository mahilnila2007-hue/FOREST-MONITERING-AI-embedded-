class GalleryItem {
  GalleryItem({
    required this.path,
    required this.timestamp,
    this.label = 'Detection capture',
  });

  final String path;
  final DateTime timestamp;
  final String label;

  Map<String, dynamic> toMap() => {
    'path': path,
    'timestamp': timestamp.toIso8601String(),
    'label': label,
  };

  factory GalleryItem.fromMap(Map<String, dynamic> map) {
    return GalleryItem(
      path: map['path']?.toString() ?? '',
      timestamp:
          DateTime.tryParse(map['timestamp']?.toString() ?? '') ??
          DateTime.now(),
      label: map['label']?.toString() ?? 'Detection capture',
    );
  }
}
