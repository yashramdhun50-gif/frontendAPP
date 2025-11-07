import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapsScreen extends StatefulWidget {
  const MapsScreen({super.key});
  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {
  // ignore: unused_field
  late GoogleMapController _controller;
  static const CameraPosition _initial = CameraPosition(target: LatLng(-20.1603, 57.5012), zoom: 12);

  final Set<Marker> _markers = {
    const Marker(markerId: MarkerId('s1'), position: LatLng(-20.1603, 57.5012), infoWindow: InfoWindow(title: 'Central Station')),
    const Marker(markerId: MarkerId('s2'), position: LatLng(-20.1700, 57.5040), infoWindow: InfoWindow(title: 'Port Louis')),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Metro Map')),
      body: GoogleMap(
        initialCameraPosition: _initial,
        markers: _markers,
        onMapCreated: (c) => _controller = c,
        myLocationEnabled: true,
        zoomControlsEnabled: false,
      ),
    );
  }
}
