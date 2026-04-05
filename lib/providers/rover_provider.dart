import 'package:flutter/material.dart';

import '../models/rover_log.dart';
import '../services/firestore_service.dart';
import '../services/rover_service.dart';

class RoverProvider extends ChangeNotifier {
  final RoverService _roverService = RoverService();
  final FirestoreService _firestoreService = FirestoreService();

  String _ipAddress = '';
  bool _isConnected = false;
  bool _autoSprayEnabled = false;
  bool _isLoading = false;
  String? _lastMessage;
  final List<RoverLog> _logs = [];

  String get ipAddress => _ipAddress;
  bool get isConnected => _isConnected;
  bool get autoSprayEnabled => _autoSprayEnabled;
  bool get isLoading => _isLoading;
  String? get lastMessage => _lastMessage;
  List<RoverLog> get logs => List.unmodifiable(_logs);

  void updateIpAddress(String value) {
    _ipAddress = value;
    notifyListeners();
  }

  Future<void> connect() async {
    _setLoading(true);
    final connected = await _roverService.testConnection(_ipAddress);
    _isConnected = connected;
    _lastMessage = connected
        ? 'Connected to rover controller'
        : 'Unable to connect to ESP32';
    _logs.insert(
      0,
      RoverLog(
        action: 'Connection',
        details: _lastMessage!,
        timestamp: DateTime.now(),
      ),
    );
    await _firestoreService.addRoverLog(_logs.first);
    _setLoading(false);
  }

  Future<void> sendCommand(String command) async {
    if (_ipAddress.isEmpty) {
      _lastMessage = 'Enter a valid IP address';
      notifyListeners();
      return;
    }
    _setLoading(true);
    final response = await _roverService.sendCommand(
      ipAddress: _ipAddress,
      command: command,
    );
    _lastMessage = response;
    final log = RoverLog(
      action: command.toUpperCase(),
      details: response,
      timestamp: DateTime.now(),
    );
    _logs.insert(0, log);
    await _firestoreService.addRoverLog(log);
    _setLoading(false);
  }

  Future<void> toggleAutoSpray(bool enabled) async {
    _autoSprayEnabled = enabled;
    if (_ipAddress.isNotEmpty) {
      final response = await _roverService.toggleAutoSpray(
        ipAddress: _ipAddress,
        enabled: enabled,
      );
      _lastMessage = response;
      final log = RoverLog(
        action: 'AUTO SPRAY',
        details: response,
        timestamp: DateTime.now(),
      );
      _logs.insert(0, log);
      await _firestoreService.addRoverLog(log);
    }
    notifyListeners();
  }

  void loadRecentLogs() {
    if (_logs.isEmpty) {
      _logs.addAll([
        RoverLog(
          action: 'FORWARD',
          details: 'Moved forward 2 meters',
          timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
        ),
        RoverLog(
          action: 'SPRAY',
          details: 'Spray triggered by AI',
          timestamp: DateTime.now().subtract(const Duration(minutes: 32)),
        ),
      ]);
    }
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
