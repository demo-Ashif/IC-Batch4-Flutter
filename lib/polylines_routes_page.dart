import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PolylinesRoutesPage extends StatefulWidget {
  const PolylinesRoutesPage({super.key});

  @override
  State<PolylinesRoutesPage> createState() => _PolylinesRoutesPageState();
}

class _PolylinesRoutesPageState extends State<PolylinesRoutesPage> {
  // Controller to manage the map
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  // Set to store all polylines (lines on the map)
  final Set<Polyline> _polylines = {};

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
    // Add a sample route when the page loads
    _addSampleRoute();
  }

  // Method to add a solid blue polyline (route)
  void _addSampleRoute() {
    // Define the route points (coordinates)
    final List<LatLng> routePoints = [
      const LatLng(37.42796133580664, -122.085749655962), // Start point
      const LatLng(37.42896133580664, -122.086749655962), // Point 2
      const LatLng(37.42996133580664, -122.087749655962), // Point 3
      const LatLng(37.43296265331129, -122.08832357078792), // End point
    ];

    setState(() {
      // Add markers at start and end points
      _markers.addAll([
        // Green marker for start point
        Marker(
          markerId: const MarkerId('start'),
          position: const LatLng(37.42796133580664, -122.085749655962),
          infoWindow: const InfoWindow(title: 'Start Point'),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
        ),
        // Red marker for end point
        Marker(
          markerId: const MarkerId('end'),
          position: const LatLng(37.43296265331129, -122.08832357078792),
          infoWindow: const InfoWindow(title: 'End Point'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      ]);

      // Add a solid blue polyline
      _polylines.add(
        Polyline(
          polylineId: const PolylineId('route_1'),
          points: routePoints, // List of points to connect
          color: Colors.blue, // Line color
          width: 5, // Line width
          patterns: [], // Empty patterns = solid line
          geodesic: true, // Follows the curve of the Earth
        ),
      );
    });
  }

  // Method to add a dashed orange polyline
  void _addDashedPolyline() {
    // Define points for the dashed route
    final List<LatLng> dashedRoute = [
      const LatLng(37.42296133580664, -122.075749655962),
      const LatLng(37.42396133580664, -122.076749655962),
      const LatLng(37.42496133580664, -122.077749655962),
    ];

    setState(() {
      // Add a dashed orange polyline
      _polylines.add(
        Polyline(
          polylineId: const PolylineId('dashed_route'),
          points: dashedRoute,
          color: Colors.orange, // Orange color
          width: 5,
          // Create dashed pattern: 30px dash, 10px gap
          patterns: [PatternItem.dash(30), PatternItem.gap(10)],
          geodesic: true,
        ),
      );
    });
  }

  // Method to clear all polylines and markers
  void _clearAll() {
    setState(() {
      _polylines.clear();
      _markers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Polylines and Routes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _initialPosition,
        polylines: _polylines, // Display all polylines
        markers: _markers, // Display all markers
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Button to add dashed polyline
          FloatingActionButton(
            heroTag: 'dashed',
            onPressed: _addDashedPolyline,
            tooltip: 'Add Dashed Polyline',
            backgroundColor: Colors.orange,
            child: const Icon(Icons.show_chart),
          ),
          const SizedBox(height: 16),
          // Button to clear all
          FloatingActionButton(
            heroTag: 'clear',
            onPressed: _clearAll,
            tooltip: 'Clear All',
            backgroundColor: Colors.red,
            child: const Icon(Icons.clear),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Polylines and Routes',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 12),
            Text(
              'How to create a polyline:',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            SizedBox(height: 8),
            Text(
              'Polyline(\n'
              '  polylineId: PolylineId(\'route_1\'),\n'
              '  points: [LatLng(...), LatLng(...)],\n'
              '  color: Colors.blue,\n'
              '  width: 5,\n'
              '  patterns: [], // Empty = solid line\n'
              ')',
              style: TextStyle(
                fontSize: 12,
                fontFamily: 'monospace',
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'For dashed line:',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            SizedBox(height: 4),
            Text(
              'patterns: [\n'
              '  PatternItem.dash(30), // 30px dash\n'
              '  PatternItem.gap(10),  // 10px gap\n'
              ']',
              style: TextStyle(
                fontSize: 12,
                fontFamily: 'monospace',
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Properties:',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            SizedBox(height: 4),
            Text(
              '• points - List of LatLng coordinates',
              style: TextStyle(fontSize: 13),
            ),
            Text(
              '• color - Line color (Colors.blue, Colors.red, etc.)',
              style: TextStyle(fontSize: 13),
            ),
            Text(
              '• width - Line thickness in pixels',
              style: TextStyle(fontSize: 13),
            ),
            Text(
              '• patterns - [] for solid, [dash, gap] for dashed',
              style: TextStyle(fontSize: 13),
            ),
            Text(
              '• geodesic - true to follow Earth\'s curvature',
              style: TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
