import 'package:flutter/material.dart';
import 'basic_map_page.dart';
import 'customize_map_properties_page.dart';
import 'add_markers_page.dart';
import 'custom_marker_icon_page.dart';
import 'map_events_page.dart';
import 'polylines_routes_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Maps Flutter Tutorial'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Google Maps Examples',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Explore different Google Maps features and implementations',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          _buildExampleCard(
            context,
            title: '1. Basic Google Maps Integration',
            description:
                'Learn how to integrate Google Maps in Flutter with basic setup',
            icon: Icons.map,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BasicMapPage()),
              );
            },
          ),
          _buildExampleCard(
            context,
            title: '2. Customize Map Properties',
            description: 'Control Zoom, Tilt, and MapType of your Google Map',
            icon: Icons.tune,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CustomizeMapPropertiesPage(),
                ),
              );
            },
          ),
          _buildExampleCard(
            context,
            title: '3. Add Map Markers',
            description: 'Learn how to add markers to your Google Map',
            icon: Icons.location_on,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddMarkersPage()),
              );
            },
          ),
          _buildExampleCard(
            context,
            title: '4. Customize Marker Icons',
            description: 'Use custom icons for your map markers',
            icon: Icons.edit,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CustomMarkerIconPage(),
                ),
              );
            },
          ),
          _buildExampleCard(
            context,
            title: '5. Handle Map Events',
            description:
                'Respond to user interactions: Tap, Drag, and Move events',
            icon: Icons.touch_app,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MapEventsPage()),
              );
            },
          ),
          _buildExampleCard(
            context,
            title: '6. Polylines and Routes',
            description: 'Draw polylines and routes on your Google Map',
            icon: Icons.route,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PolylinesRoutesPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildExampleCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            icon,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
