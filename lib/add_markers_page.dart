import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddMarkersPage extends StatefulWidget {
  const AddMarkersPage({super.key});

  @override
  State<AddMarkersPage> createState() => _AddMarkersPageState();
}

class _AddMarkersPageState extends State<AddMarkersPage> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  // Set of markers
  final Set<Marker> _markers = {};

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.0,
  );

  @override
  void initState() {
    super.initState();
    _addInitialMarkers();
  }

  void _addInitialMarkers() {
    setState(() {
      _markers.addAll([
        const Marker(
          markerId: MarkerId('marker_1'),
          position: LatLng(37.42796133580664, -122.085749655962),
          infoWindow: InfoWindow(
            title: 'Google Plex',
            snippet: 'This is Google Plex location',
          ),
        ),
        const Marker(
          markerId: MarkerId('marker_2'),
          position: LatLng(37.43296265331129, -122.08832357078792),
          infoWindow: InfoWindow(
            title: 'Lake Location',
            snippet: 'This is a lake location',
          ),
        ),
        const Marker(
          markerId: MarkerId('marker_3'),
          position: LatLng(37.42296133580664, -122.075749655962),
          infoWindow: InfoWindow(
            title: 'Custom Location',
            snippet: 'Another interesting location',
          ),
        ),
      ]);
    });
  }

  void _addMarkerAtPosition(LatLng position) {
    final String markerId = 'marker_${_markers.length + 1}';
    setState(() {
      _markers.add(
        Marker(
          markerId: MarkerId(markerId),
          position: position,
          infoWindow: InfoWindow(
            title: 'Marker ${_markers.length + 1}',
            snippet: 'Lat: ${position.latitude.toStringAsFixed(6)}, '
                'Lng: ${position.longitude.toStringAsFixed(6)}',
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Map Markers'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _initialPosition,
        markers: _markers,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
        onTap: (LatLng position) {
          _addMarkerAtPosition(position);
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'clear',
            onPressed: () {
              setState(() {
                _markers.clear();
                _addInitialMarkers();
              });
            },
            tooltip: 'Reset Markers',
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(height: 16),
          FloatingActionButton.extended(
            heroTag: 'info',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Total markers: ${_markers.length}\n'
                    'Tap on the map to add a new marker',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            label: const Text('Info'),
            icon: const Icon(Icons.info),
          ),
        ],
      ),
    );
  }
}

