import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapEventsPage extends StatefulWidget {
  const MapEventsPage({super.key});

  @override
  State<MapEventsPage> createState() => _MapEventsPageState();
}

class _MapEventsPageState extends State<MapEventsPage> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  LatLng? _tappedPosition;
  LatLng? _draggedPosition;
  CameraPosition? _currentCameraPosition;
  int _tapCount = 0;
  int _dragCount = 0;
  int _moveCount = 0;

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.0,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Handle Map Events'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _initialPosition,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
            onTap: (LatLng position) {
              setState(() {
                _tappedPosition = position;
                _tapCount++;
              });
              _showSnackBar('Map tapped at: ${position.latitude.toStringAsFixed(6)}, '
                  '${position.longitude.toStringAsFixed(6)}');
            },
            onLongPress: (LatLng position) {
              _showSnackBar('Map long pressed at: ${position.latitude.toStringAsFixed(6)}, '
                  '${position.longitude.toStringAsFixed(6)}');
            },
            onCameraMove: (CameraPosition position) {
              setState(() {
                _currentCameraPosition = position;
                _moveCount++;
              });
            },
            onCameraMoveStarted: () {
              setState(() {
                _dragCount++;
              });
              _showSnackBar('Camera move started');
            },
            onCameraIdle: () {
              if (_currentCameraPosition != null) {
                setState(() {
                  _draggedPosition = _currentCameraPosition!.target;
                });
                _showSnackBar('Camera idle at: '
                    '${_currentCameraPosition!.target.latitude.toStringAsFixed(6)}, '
                    '${_currentCameraPosition!.target.longitude.toStringAsFixed(6)}');
              }
            },
          ),
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Event Statistics',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Taps: $_tapCount'),
                    Text('Drags: $_dragCount'),
                    Text('Moves: $_moveCount'),
                    if (_tappedPosition != null) ...[
                      const SizedBox(height: 8),
                      const Divider(),
                      const Text(
                        'Last Tap Position:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Lat: ${_tappedPosition!.latitude.toStringAsFixed(6)}',
                      ),
                      Text(
                        'Lng: ${_tappedPosition!.longitude.toStringAsFixed(6)}',
                      ),
                    ],
                    if (_draggedPosition != null) ...[
                      const SizedBox(height: 8),
                      const Divider(),
                      const Text(
                        'Last Drag Position:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Lat: ${_draggedPosition!.latitude.toStringAsFixed(6)}',
                      ),
                      Text(
                        'Lng: ${_draggedPosition!.longitude.toStringAsFixed(6)}',
                      ),
                    ],
                    if (_currentCameraPosition != null) ...[
                      const SizedBox(height: 8),
                      const Divider(),
                      const Text(
                        'Current Camera:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text('Zoom: ${_currentCameraPosition!.zoom.toStringAsFixed(1)}'),
                      Text('Tilt: ${_currentCameraPosition!.tilt.toStringAsFixed(1)}°'),
                      Text('Bearing: ${_currentCameraPosition!.bearing.toStringAsFixed(1)}°'),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _tapCount = 0;
            _dragCount = 0;
            _moveCount = 0;
            _tappedPosition = null;
            _draggedPosition = null;
          });
          _showSnackBar('Statistics reset');
        },
        tooltip: 'Reset Statistics',
        child: const Icon(Icons.refresh),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}

