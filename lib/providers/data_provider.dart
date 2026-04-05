import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../models/rover_log.dart';
import '../models/spray_log.dart';
import '../services/firestore_service.dart';

class DataProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  final List<SprayLog> _sprayLogs = [];
  final List<RoverLog> _movementLogs = [];
  final List<RoverLog> _infectionLogs = [];

  List<SprayLog> get sprayLogs => List.unmodifiable(_sprayLogs);
  List<RoverLog> get movementLogs => List.unmodifiable(_movementLogs);
  List<RoverLog> get infectionLogs => List.unmodifiable(_infectionLogs);

  List<FlSpot> get weeklyLineData => const [
    FlSpot(0, 4),
    FlSpot(1, 5),
    FlSpot(2, 6),
    FlSpot(3, 4.5),
    FlSpot(4, 7),
    FlSpot(5, 6.2),
    FlSpot(6, 7.8),
  ];

  List<FlSpot> get sprayBarData => const [
    FlSpot(0, 3),
    FlSpot(1, 4),
    FlSpot(2, 2),
    FlSpot(3, 5),
    FlSpot(4, 6),
    FlSpot(5, 4),
  ];

  void loadDashboardData() {
    if (_sprayLogs.isEmpty) {
      _sprayLogs.addAll([
        SprayLog(
          title: 'Scheduled spray',
          message: 'Applied on north crop line',
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        ),
        SprayLog(
          title: 'Emergency spray',
          message: 'Triggered after severe infection',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ]);
      _movementLogs.addAll([
        RoverLog(
          action: 'Left',
          details: 'Moved to row B4',
          timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
        ),
        RoverLog(
          action: 'Stop',
          details: 'Paused near infected segment',
          timestamp: DateTime.now().subtract(const Duration(minutes: 25)),
        ),
      ]);
      _infectionLogs.addAll([
        RoverLog(
          action: 'Moderate',
          details: 'Rust disease detected',
          timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        ),
        RoverLog(
          action: 'Severe',
          details: 'Blight detected, auto spray triggered',
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
        ),
      ]);
    }
    notifyListeners();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> get sprayStream =>
      _firestoreService.sprayStream();
  Stream<QuerySnapshot<Map<String, dynamic>>> get roverStream =>
      _firestoreService.roverStream();
}
