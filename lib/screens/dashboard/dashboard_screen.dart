import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/dashboard_provider.dart';
import '../detection/detection_screen.dart';
import '../../screens/gallery/gallery_screen.dart';
import '../../screens/rover/rover_location_screen.dart';
import '../../widgets/metric_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/status_badge.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<DashboardProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('AGROSPRAY AI'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const GalleryScreen())),
            icon: const Icon(Icons.collections_rounded),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const RoverLocationScreen()),
            ),
            icon: const Icon(Icons.map_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Smart agriculture command center',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Monitor disease severity, rover activity, and spray status in one dashboard.',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: 16),
                const StatusBadge(
                  label: 'Live monitoring',
                  color: Colors.white,
                  icon: Icons.radar_rounded,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(
            title: 'Overview',
            subtitle: 'Live system indicators and crop health snapshot',
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.06,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              MetricCard(
                title: 'Healthy Plants',
                value: '${dashboard.healthy}',
                icon: Icons.eco_rounded,
                color: Colors.green,
              ),
              MetricCard(
                title: 'Mild Infection',
                value: '${dashboard.mild}',
                icon: Icons.water_drop_rounded,
                color: Colors.lightGreen,
              ),
              MetricCard(
                title: 'Rover Status',
                value: dashboard.roverConnected ? 'Connected' : 'Disconnected',
                icon: Icons.precision_manufacturing_rounded,
                color: dashboard.roverConnected
                    ? Colors.teal
                    : Colors.redAccent,
              ),
              MetricCard(
                title: 'Spray Events',
                value: '${dashboard.sprayCount}',
                icon: Icons.opacity_rounded,
                color: Colors.orange,
              ),
            ],
          ),
          const SizedBox(height: 20),
          const SectionHeader(
            title: 'Infection trend',
            subtitle: 'Weekly disease activity with AI supervision',
          ),
          const SizedBox(height: 12),
          Container(
            height: 220,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: dashboard.infectionTrend,
                    isCurved: true,
                    barWidth: 4,
                    color: Theme.of(context).colorScheme.primary,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.12),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(
            title: 'Quick actions',
            subtitle: 'Open gallery or location tracking',
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ActionChip(
                label: const Text('Gallery'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const GalleryScreen()),
                ),
              ),
              ActionChip(
                label: const Text('Location'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const RoverLocationScreen(),
                  ),
                ),
              ),
              ActionChip(
                label: const Text('Detection'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const DetectionScreen()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
