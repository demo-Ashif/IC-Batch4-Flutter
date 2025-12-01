import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomizeMapPropertiesPage extends StatefulWidget {
  const CustomizeMapPropertiesPage({super.key});

  @override
  State<CustomizeMapPropertiesPage> createState() =>
      _CustomizeMapPropertiesPageState();
}

class _CustomizeMapPropertiesPageState
    extends State<CustomizeMapPropertiesPage> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  MapType _currentMapType = MapType.normal;
  double _zoomLevel = 14.0;
  double _tilt = 0.0;

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.0,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customize Map Properties'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Stack(
        children: [
          GoogleMap(
            mapType: _currentMapType,
            initialCameraPosition: _initialPosition,
            zoomControlsEnabled: true,
            zoomGesturesEnabled: true,
            tiltGesturesEnabled: true,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
            onCameraMove: (CameraPosition position) {
              setState(() {
                _zoomLevel = position.zoom;
                _tilt = position.tilt;
              });
            },
          ),
          Positioned(
            top: 16,
            right: 16,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Map Properties',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Zoom: ${_zoomLevel.toStringAsFixed(1)}'),
                    Text('Tilt: ${_tilt.toStringAsFixed(1)}°'),
                    const SizedBox(height: 12),
                    const Text(
                      'Map Type:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    DropdownButton<MapType>(
                      value: _currentMapType,
                      items: const [
                        DropdownMenuItem(
                          value: MapType.normal,
                          child: Text('Normal'),
                        ),
                        DropdownMenuItem(
                          value: MapType.satellite,
                          child: Text('Satellite'),
                        ),
                        DropdownMenuItem(
                          value: MapType.terrain,
                          child: Text('Terrain'),
                        ),
                        DropdownMenuItem(
                          value: MapType.hybrid,
                          child: Text('Hybrid'),
                        ),
                      ],
                      onChanged: (MapType? newType) {
                        if (newType != null) {
                          setState(() {
                            _currentMapType = newType;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
