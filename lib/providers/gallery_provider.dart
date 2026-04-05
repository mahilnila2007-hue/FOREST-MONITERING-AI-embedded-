import 'package:flutter/material.dart';

import '../models/gallery_item.dart';

class GalleryProvider extends ChangeNotifier {
  final List<GalleryItem> _items = [];

  List<GalleryItem> get items => List.unmodifiable(_items);

  void loadGalleryItems() {
    if (_items.isEmpty) {
      _items.addAll([
        GalleryItem(
          path: '',
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          label: 'Rust sample',
        ),
        GalleryItem(
          path: '',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          label: 'Healthy leaf sample',
        ),
        GalleryItem(
          path: '',
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
          label: 'Mildew sample',
        ),
      ]);
    }
    notifyListeners();
  }
}
