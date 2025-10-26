import 'package:flutter/material.dart';

/// Comprehensive example showing responsive design principles
/// This demonstrates how to create layouts that adapt to different screen sizes
class ResponsiveExampleScreen extends StatelessWidget {
  const ResponsiveExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Design Demo'),
        backgroundColor: Colors.blue.shade700,
      ),
      body: const ResponsiveLayout(),
    );
  }
}

/// This widget demonstrates the responsive layout structure
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Breakpoints for different screen sizes
    // Mobile: < 600px
    // Tablet: 600-1200px
    // Desktop: > 1200px

    if (screenWidth < 600) {
      return const MobileLayout();
    } else if (screenWidth >= 600 && screenWidth < 1200) {
      return const TabletLayout();
    } else {
      return const DesktopLayout();
    }
  }
}

/// Mobile Layout: Single Column
/// Best for screens < 600px width
class MobileLayout extends StatelessWidget {
  const MobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildHeader('Mobile Layout', 'Screen width < 600px'),
        const SizedBox(height: 16),
        _buildInfoCard(
          'Characteristics:',
          '• Single column layout\n• Full-width widgets\n• Stacked elements\n• Scrolling content',
          Colors.blue,
        ),
        const SizedBox(height: 16),
        _buildExampleCard('Example: Card Grid', _buildMobileCardGrid()),
        const SizedBox(height: 16),
        _buildTextExample('Responsive Text', 14, 16, 18),
        const SizedBox(height: 16),
        _buildSpacingExample(),
      ],
    );
  }

  Widget _buildMobileCardGrid() {
    return GridView.count(
      crossAxisCount: 1, // Single column on mobile
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      children: List.generate(2, (index) => _buildGridCard(index)),
    );
  }
}

/// Tablet Layout: Two Columns
/// Best for screens 600px - 1200px width
class TabletLayout extends StatelessWidget {
  const TabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.grey.shade100,
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                _buildHeader('Tablet Layout', 'Screen width 600-1200px'),
                const SizedBox(height: 16),
                _buildInfoCard(
                  'Characteristics:',
                  '• Two column layout\n• Sidebar + content\n• Moderate spacing\n• Balanced elements',
                  Colors.green,
                ),
                const SizedBox(height: 16),
                _buildTextExample('Responsive Text', 16, 18, 20),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.grey.shade50,
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                _buildExampleCard('Example: Card Grid', _buildTabletCardGrid()),
                const SizedBox(height: 16),
                _buildSpacingExample(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabletCardGrid() {
    return GridView.count(
      crossAxisCount: 2, // Two columns on tablet
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: List.generate(4, (index) => _buildGridCard(index)),
    );
  }
}

/// Desktop Layout: Multiple Columns with Complex Structure
/// Best for screens > 1200px width
class DesktopLayout extends StatelessWidget {
  const DesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left sidebar
        SizedBox(
          width: 250,
          child: Container(
            color: Colors.blue.shade50,
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                _buildHeader('Desktop Layout', 'Screen width > 1200px'),
                const SizedBox(height: 24),
                _buildInfoCard(
                  'Characteristics:',
                  '• Multi-column\n• Sidebar + main + details\n• Max width constraint\n• Rich interactions',
                  Colors.purple,
                ),
                const SizedBox(height: 24),
                _buildTextExample('Responsive Text', 18, 20, 22),
              ],
            ),
          ),
        ),
        // Main content
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Main Content Area',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Expanded(child: _buildDesktopCardGrid()),
              ],
            ),
          ),
        ),
        // Right panel
        SizedBox(
          width: 300,
          child: Container(
            color: Colors.green.shade50,
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                const Text(
                  'Additional Panel',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildSpacingExample(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopCardGrid() {
    return GridView.count(
      crossAxisCount: 3, // Three columns on desktop
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: List.generate(9, (index) => _buildGridCard(index)),
    );
  }
}

// Helper widget builders
Widget _buildHeader(String title, String subtitle) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 4),
      Text(
        subtitle,
        style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
      ),
    ],
  );
}

Widget _buildInfoCard(String title, String content, Color color) {
  // Create lighter background and darker text colors
  Color backgroundColor;
  Color titleColor;
  Color textColor;

  if (color == Colors.blue) {
    backgroundColor = Colors.blue.shade50;
    titleColor = Colors.blue.shade700;
    textColor = Colors.blue.shade900;
  } else if (color == Colors.green) {
    backgroundColor = Colors.green.shade50;
    titleColor = Colors.green.shade700;
    textColor = Colors.green.shade900;
  } else if (color == Colors.purple) {
    backgroundColor = Colors.purple.shade50;
    titleColor = Colors.purple.shade700;
    textColor = Colors.purple.shade900;
  } else {
    backgroundColor = Colors.grey.shade50;
    titleColor = Colors.grey.shade700;
    textColor = Colors.grey.shade900;
  }

  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: backgroundColor,
      border: Border.all(color: color),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: titleColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(content, style: TextStyle(color: textColor)),
      ],
    ),
  );
}

Widget _buildExampleCard(String title, Widget content) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        content,
      ],
    ),
  );
}

Widget _buildGridCard(int index) {
  final colors = [Colors.blue, Colors.green, Colors.orange];
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: colors[index % 3].shade100,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.dashboard, size: 40, color: colors[index % 3].shade700),
        const SizedBox(height: 8),
        Text(
          'Card ${index + 1}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: colors[index % 3].shade900,
          ),
        ),
      ],
    ),
  );
}

Widget _buildTextExample(
  String label,
  double mobile,
  double tablet,
  double desktop,
) {
  // This would normally check actual screen size, but simplified here
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(
          'Font sizes adapt: Mobile=$mobile, Tablet=$tablet, Desktop=$desktop',
          style: const TextStyle(fontSize: 14),
        ),
      ],
    ),
  );
}

Widget _buildSpacingExample() {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Responsive Spacing',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Padding and margins scale with screen size',
          style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
        ),
      ],
    ),
  );
}
