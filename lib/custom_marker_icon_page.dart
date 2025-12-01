import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomMarkerIconPage extends StatefulWidget {
  const CustomMarkerIconPage({super.key});

  @override
  State<CustomMarkerIconPage> createState() => _CustomMarkerIconPageState();
}

class _CustomMarkerIconPageState extends State<CustomMarkerIconPage> {
  // Controller to manage the map
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  // Set to store all markers
  final Set<Marker> _markers = {};

  // Initial camera position
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.0,
  );

  @override
  void initState() {
    super.initState();
    // Add markers when the page loads
    _addMarkers();
  }

  void _addMarkers() {
    setState(() {
      _markers.addAll([
        // Red marker - using defaultMarkerWithHue
        Marker(
          markerId: const MarkerId('red_marker'),
          position: const LatLng(37.42796133580664, -122.085749655962),
          // Change marker color to red
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: const InfoWindow(
            title: 'Red Marker',
            snippet: 'This is a red colored marker',
          ),
        ),

        // Green marker
        Marker(
          markerId: const MarkerId('green_marker'),
          position: const LatLng(37.43296265331129, -122.08832357078792),
          // Change marker color to green
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
          infoWindow: const InfoWindow(
            title: 'Green Marker',
            snippet: 'This is a green colored marker',
          ),
        ),

        // Blue marker
        Marker(
          markerId: const MarkerId('blue_marker'),
          position: const LatLng(37.42296133580664, -122.075749655962),
          // Change marker color to blue
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: const InfoWindow(
            title: 'Blue Marker',
            snippet: 'This is a blue colored marker',
          ),
        ),

        // Orange marker
        Marker(
          markerId: const MarkerId('orange_marker'),
          position: const LatLng(37.41796133580664, -122.080749655962),
          // Change marker color to orange
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueOrange,
          ),
          infoWindow: const InfoWindow(
            title: 'Orange Marker',
            snippet: 'This is an orange colored marker',
          ),
        ),

        // Default marker (no color specified)
        const Marker(
          markerId: MarkerId('default_marker'),
          position: LatLng(37.41296133580664, -122.085749655962),
          infoWindow: InfoWindow(
            title: 'Default Marker',
            snippet: 'This is the default red marker',
          ),
        ),
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Marker Icons'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _initialPosition,
        markers: _markers,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Custom Marker Colors',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 12),
            Text(
              'How to change marker color:',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            SizedBox(height: 8),
            Text(
              'icon: BitmapDescriptor.defaultMarkerWithHue(\n'
              '  BitmapDescriptor.hueRed\n'
              ')',
              style: TextStyle(
                fontSize: 12,
                fontFamily: 'monospace',
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Available colors:',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            SizedBox(height: 4),
            Text('• hueRed - Red marker', style: TextStyle(fontSize: 13)),
            Text('• hueGreen - Green marker', style: TextStyle(fontSize: 13)),
            Text('• hueBlue - Blue marker', style: TextStyle(fontSize: 13)),
            Text('• hueOrange - Orange marker', style: TextStyle(fontSize: 13)),
            Text('• hueYellow - Yellow marker', style: TextStyle(fontSize: 13)),
            Text('• hueViolet - Violet marker', style: TextStyle(fontSize: 13)),
            Text('• hueCyan - Cyan marker', style: TextStyle(fontSize: 13)),
            Text(
              '• hueMagenta - Magenta marker',
              style: TextStyle(fontSize: 13),
            ),
            Text('• hueRose - Rose marker', style: TextStyle(fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
