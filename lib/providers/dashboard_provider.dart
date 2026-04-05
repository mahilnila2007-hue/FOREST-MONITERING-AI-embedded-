import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DashboardProvider extends ChangeNotifier {
  int _healthy = 58;
  int _mild = 21;
  int _moderate = 12;
  int _severe = 9;
  bool _roverConnected = true;
  int _sprayCount = 18;

  int get healthy => _healthy;
  int get mild => _mild;
  int get moderate => _moderate;
  int get severe => _severe;
  bool get roverConnected => _roverConnected;
  int get sprayCount => _sprayCount;

  List<FlSpot> get infectionTrend => const [
    FlSpot(0, 2),
    FlSpot(1, 3),
    FlSpot(2, 2.5),
    FlSpot(3, 4),
    FlSpot(4, 5.5),
    FlSpot(5, 4.8),
    FlSpot(6, 6.2),
  ];

  void loadDemoData() {
    notifyListeners();
  }

  void updateSummary({
    required int healthy,
    required int mild,
    required int moderate,
    required int severe,
    required bool roverConnected,
    required int sprayCount,
  }) {
    _healthy = healthy;
    _mild = mild;
    _moderate = moderate;
    _severe = severe;
    _roverConnected = roverConnected;
    _sprayCount = sprayCount;
    notifyListeners();
  }
}
