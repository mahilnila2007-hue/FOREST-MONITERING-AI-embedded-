import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/gallery_provider.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/section_header.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gallery = context.watch<GalleryProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Detection Gallery')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SectionHeader(
              title: 'Captured images',
              subtitle: 'History of camera captures and AI scans',
            ),
            const SizedBox(height: 12),
            Expanded(
              child: gallery.items.isEmpty
                  ? const EmptyState(
                      title: 'No gallery items',
                      subtitle:
                          'Captured images will appear here with timestamps.',
                      icon: Icons.photo_library_rounded,
                    )
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.85,
                          ),
                      itemCount: gallery.items.length,
                      itemBuilder: (context, index) {
                        final item = gallery.items[index];
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.primary
                                        .withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Center(
                                    child: Icon(Icons.image_rounded, size: 36),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item.label,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.timestamp.toString(),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
