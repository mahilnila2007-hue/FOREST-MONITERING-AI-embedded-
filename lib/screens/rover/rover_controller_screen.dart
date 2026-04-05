import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/rover_provider.dart';
import '../../utils/validators.dart';
import '../../widgets/agri_button.dart';
import '../../widgets/agri_text_field.dart';
import '../../widgets/section_header.dart';
import '../../widgets/status_badge.dart';

class RoverControllerScreen extends StatefulWidget {
  const RoverControllerScreen({super.key});

  @override
  State<RoverControllerScreen> createState() => _RoverControllerScreenState();
}

class _RoverControllerScreenState extends State<RoverControllerScreen> {
  final _ipController = TextEditingController();

  @override
  void dispose() {
    _ipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rover = context.watch<RoverProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Rover Controller')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SectionHeader(
            title: 'ESP32 connection',
            subtitle: 'Enter the rover controller IP address and connect',
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                AgriTextField(
                  controller: _ipController,
                  label: 'ESP32 IP address',
                  validator: Validators.ipAddress,
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.language_rounded,
                  hintText: '192.168.4.1',
                ),
                const SizedBox(height: 12),
                AgriButton(
                  label: rover.isConnected ? 'Reconnect' : 'Connect',
                  icon: Icons.wifi_rounded,
                  isLoading: rover.isLoading,
                  onPressed: () {
                    final validation = Validators.ipAddress(_ipController.text);
                    if (validation != null) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(validation)));
                      return;
                    }
                    rover.updateIpAddress(_ipController.text.trim());
                    rover.connect();
                  },
                ),
                const SizedBox(height: 12),
                StatusBadge(
                  label: rover.isConnected ? 'Connected' : 'Disconnected',
                  color: rover.isConnected ? Colors.green : Colors.red,
                  icon: rover.isConnected
                      ? Icons.link_rounded
                      : Icons.link_off_rounded,
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Auto-spray mode'),
                  subtitle: const Text(
                    'AI controls pesticide spraying automatically',
                  ),
                  value: rover.autoSprayEnabled,
                  onChanged: (value) {
                    rover.updateIpAddress(_ipController.text.trim());
                    rover.toggleAutoSpray(value);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(
            title: 'Movement controls',
            subtitle: 'Send rover motion commands to the ESP32',
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _ControlTile(
                label: 'Forward',
                icon: Icons.keyboard_arrow_up_rounded,
                onTap: () => rover.sendCommand('forward'),
              ),
              _ControlTile(
                label: 'Left',
                icon: Icons.keyboard_arrow_left_rounded,
                onTap: () => rover.sendCommand('left'),
              ),
              _ControlTile(
                label: 'Stop',
                icon: Icons.stop_rounded,
                onTap: () => rover.sendCommand('stop'),
              ),
              _ControlTile(
                label: 'Right',
                icon: Icons.keyboard_arrow_right_rounded,
                onTap: () => rover.sendCommand('right'),
              ),
              _ControlTile(
                label: 'Backward',
                icon: Icons.keyboard_arrow_down_rounded,
                onTap: () => rover.sendCommand('backward'),
              ),
              _ControlTile(
                label: 'Spray',
                icon: Icons.opacity_rounded,
                onTap: () => rover.sendCommand('spray'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (rover.lastMessage != null) ...[
            StatusBadge(
              label: rover.lastMessage!,
              color: Colors.teal,
              icon: Icons.info_outline_rounded,
            ),
            const SizedBox(height: 20),
          ],
          const SectionHeader(
            title: 'Live status',
            subtitle: 'Recent rover actions and system messages',
          ),
          const SizedBox(height: 12),
          ...rover.logs.map(
            (log) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    log.action,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    log.details,
                    style: const TextStyle(color: Colors.black54),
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

class _ControlTile extends StatelessWidget {
  const _ControlTile({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
