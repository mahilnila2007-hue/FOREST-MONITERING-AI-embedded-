import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/detection_provider.dart';
import '../../widgets/agri_button.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/section_header.dart';
import '../../widgets/status_badge.dart';

class DetectionScreen extends StatelessWidget {
  const DetectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final detection = context.watch<DetectionProvider>();
    final result = detection.latestResult;
    return Scaffold(
      appBar: AppBar(title: const Text('AI Detection')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SectionHeader(
            title: 'Plant disease detection',
            subtitle:
                'Capture or upload a leaf image and analyze it with the AI model',
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: AgriButton(
                        label: 'Camera',
                        icon: Icons.camera_alt_rounded,
                        onPressed: () => detection.pickFromCamera(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AgriButton(
                        label: 'Gallery',
                        icon: Icons.photo_library_rounded,
                        onPressed: () => detection.pickFromGallery(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (detection.selectedImage != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.file(
                      File(detection.selectedImage!.path),
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  const EmptyState(
                    title: 'No image selected',
                    subtitle: 'Use camera or gallery to start a detection run.',
                    icon: Icons.image_search_rounded,
                  ),
                const SizedBox(height: 16),
                AgriButton(
                  label: 'Run AI Detection',
                  icon: Icons.bolt_rounded,
                  isLoading: detection.isLoading,
                  onPressed: () => detection.analyzeImage(),
                ),
              ],
            ),
          ),
          if (detection.errorMessage != null) ...[
            const SizedBox(height: 12),
            StatusBadge(
              label: detection.errorMessage!,
              color: Colors.red,
              icon: Icons.error_outline_rounded,
            ),
          ],
          if (result != null) ...[
            const SizedBox(height: 20),
            const SectionHeader(
              title: 'Latest result',
              subtitle: 'Disease name, severity, and recommendation',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    result.diseaseName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Severity: ${result.severityLevel}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Confidence: ${(result.confidence * 100).toStringAsFixed(1)}%',
                  ),
                  const SizedBox(height: 12),
                  Text(
                    result.recommendation,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 12),
                  StatusBadge(
                    label: result.severityLevel == 'Healthy'
                        ? 'No spray needed'
                        : 'Spray recommended',
                    color: result.severityLevel == 'Healthy'
                        ? Colors.green
                        : Colors.orange,
                    icon: Icons.spa_rounded,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          const SectionHeader(
            title: 'Detection history',
            subtitle: 'Recent AI analysis runs',
          ),
          const SizedBox(height: 12),
          ...detection.recentResults.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.verified_rounded,
                    color: item.severityLevel == 'Healthy'
                        ? Colors.green
                        : Colors.orange,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.diseaseName,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text('${item.severityLevel} - ${item.timestamp}'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
