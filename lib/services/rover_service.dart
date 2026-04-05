import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class RoverService {
  Future<bool> testConnection(String ipAddress) async {
    try {
      final response = await http
          .get(Uri.parse('http://$ipAddress/status'))
          .timeout(const Duration(seconds: 8));
      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (_) {
      return false;
    }
  }

  Future<String> sendCommand({
    required String ipAddress,
    required String command,
    Map<String, String>? payload,
  }) async {
    final uri = Uri.parse('http://$ipAddress/command');
    try {
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'command': command,
              if (payload != null) ...payload,
            }),
          )
          .timeout(const Duration(seconds: 8));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return 'Command sent: $command';
      }
      return 'ESP32 returned ${response.statusCode}';
    } on SocketException {
      return 'Network error. Check IP address and Wi-Fi connection.';
    } catch (error) {
      return 'Failed to send command: $error';
    }
  }

  Future<String> toggleAutoSpray({
    required String ipAddress,
    required bool enabled,
  }) async {
    return sendCommand(
      ipAddress: ipAddress,
      command: enabled ? 'auto_on' : 'auto_off',
    );
  }
}
