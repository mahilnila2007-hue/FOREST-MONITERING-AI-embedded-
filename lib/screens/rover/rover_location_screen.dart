import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../widgets/section_header.dart';

class RoverLocationScreen extends StatefulWidget {
  const RoverLocationScreen({super.key});

  @override
  State<RoverLocationScreen> createState() => _RoverLocationScreenState();
}

class _RoverLocationScreenState extends State<RoverLocationScreen> {
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(37.4279, -122.0857),
    zoom: 16,
  );

  final Set<Marker> _markers = {
    const Marker(
      markerId: MarkerId('rover'),
      position: LatLng(37.4279, -122.0857),
      infoWindow: InfoWindow(title: 'AGROSPRAY rover'),
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rover Location')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SectionHeader(
              title: 'GPS tracking',
              subtitle: 'Live rover location fetched from backend GPS data',
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: GoogleMap(
                  initialCameraPosition: _initialPosition,
                  markers: _markers,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Replace the demo location with your backend GPS feed for live field tracking.',
            ),
          ],
        ),
      ),
    );
  }
}
