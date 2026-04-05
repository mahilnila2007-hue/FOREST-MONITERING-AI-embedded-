import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/data_provider.dart';
import '../../widgets/section_header.dart';

class DataMonitoringScreen extends StatelessWidget {
  const DataMonitoringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = context.watch<DataProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Data Monitoring')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SectionHeader(
            title: 'Analytics dashboard',
            subtitle: 'Review spray logs, movement history, and infection data',
          ),
          const SizedBox(height: 12),
          Container(
            height: 220,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: BarChart(
              BarChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: data.sprayBarData
                    .map(
                      (spot) => BarChartGroupData(
                        x: spot.x.toInt(),
                        barRods: [
                          BarChartRodData(
                            toY: spot.y,
                            color: Theme.of(context).colorScheme.primary,
                            width: 14,
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(
            title: 'Spray logs',
            subtitle: 'Latest spray actions recorded in the system',
          ),
          const SizedBox(height: 12),
          ...data.sprayLogs.map(
            (item) => _LogCard(
              title: item.title,
              subtitle: item.message,
              date: item.timestamp.toString(),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(
            title: 'Movement history',
            subtitle: 'Rover movement and stop events',
          ),
          const SizedBox(height: 12),
          ...data.movementLogs.map(
            (item) => _LogCard(
              title: item.action,
              subtitle: item.details,
              date: item.timestamp.toString(),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(
            title: 'Detection logs',
            subtitle: 'Infection detection and severity markers',
          ),
          const SizedBox(height: 12),
          ...data.infectionLogs.map(
            (item) => _LogCard(
              title: item.action,
              subtitle: item.details,
              date: item.timestamp.toString(),
            ),
          ),
        ],
      ),
    );
  }
}

class _LogCard extends StatelessWidget {
  const _LogCard({
    required this.title,
    required this.subtitle,
    required this.date,
  });

  final String title;
  final String subtitle;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 6),
          Text(
            date,
            style: const TextStyle(color: Colors.black45, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
