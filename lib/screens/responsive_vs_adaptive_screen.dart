import 'package:flutter/material.dart';

/// This screen demonstrates the difference between Responsive and Adaptive design
class ResponsiveVsAdaptiveScreen extends StatelessWidget {
  const ResponsiveVsAdaptiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive vs Adaptive'),
        backgroundColor: Colors.purple.shade700,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return constraints.maxWidth < 600
              ? const SingleColumnComparison()
              : const TwoColumnComparison();
        },
      ),
    );
  }
}

/// Single column layout for mobile
class SingleColumnComparison extends StatelessWidget {
  const SingleColumnComparison({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const ComparisonCard(
          title: 'RESPONSIVE DESIGN',
          examples: [ResponsiveExample(), ResponsiveExample()],
        ),
        const SizedBox(height: 32),
        const ComparisonCard(
          title: 'ADAPTIVE DESIGN',
          examples: [AdaptiveExample(), AdaptiveExample()],
        ),
      ],
    );
  }
}

/// Two column layout for larger screens
class TwoColumnComparison extends StatelessWidget {
  const TwoColumnComparison({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            color: Colors.blue.shade50,
            child: const SingleColumnComparison(),
          ),
        ),
        const SizedBox(width: 2),
        Expanded(
          child: Container(
            color: Colors.green.shade50,
            child: const SingleColumnComparison(),
          ),
        ),
      ],
    );
  }
}

/// Comparison card widget
class ComparisonCard extends StatelessWidget {
  final String title;
  final List<Widget> examples;

  const ComparisonCard({
    super.key,
    required this.title,
    required this.examples,
  });

  @override
  Widget build(BuildContext context) {
    final isResponsive = title.contains('RESPONSIVE');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isResponsive ? Colors.blue : Colors.green,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isResponsive
                  ? Colors.blue.shade100
                  : Colors.green.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isResponsive
                    ? Colors.blue.shade900
                    : Colors.green.shade900,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...examples,
        ],
      ),
    );
  }
}

/// RESPONSIVE EXAMPLE
/// Same widgets, different layout based on available space
class ResponsiveExample extends StatelessWidget {
  const ResponsiveExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '✓ Responsive Approach',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Key Principle: Same components, different arrangement',
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(height: 4),
              Text('• Fluid grid system', style: TextStyle(fontSize: 12)),
              Text('• Flexible images', style: TextStyle(fontSize: 12)),
              Text('• Media queries', style: TextStyle(fontSize: 12)),
              Text(
                '• Relative units (%, vw, vh)',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Visual demonstration
        _buildResponsiveGrid(),
      ],
    );
  }

  Widget _buildResponsiveGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive: Changes columns based on width
        int crossAxisCount;
        if (constraints.maxWidth < 300) {
          crossAxisCount = 1;
        } else if (constraints.maxWidth < 400) {
          crossAxisCount = 2;
        } else {
          crossAxisCount = 3;
        }

        return GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
          childAspectRatio: 1.0,
          children: List.generate(
            crossAxisCount * 2,
            (index) => Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade200,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: Colors.blue.shade900,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// ADAPTIVE EXAMPLE
/// Different widgets for different screen sizes/device types
class AdaptiveExample extends StatelessWidget {
  const AdaptiveExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '✓ Adaptive Approach',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Key Principle: Different UI for different devices',
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(height: 4),
              Text(
                '• Platform-specific widgets',
                style: TextStyle(fontSize: 12),
              ),
              Text('• Device-specific layouts', style: TextStyle(fontSize: 12)),
              Text('• Tailored interactions', style: TextStyle(fontSize: 12)),
              Text(
                '• Optimized for device type',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Visual demonstration
        _buildAdaptiveContent(context),
      ],
    );
  }

  Widget _buildAdaptiveContent(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Adaptive: Shows completely different UI based on size
        if (constraints.maxWidth < 300) {
          // Small screen: Compact list
          return Container(
            decoration: BoxDecoration(
              color: Colors.green.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                _buildAdaptiveItem('Compact Layout', Icons.view_headline),
                _buildAdaptiveItem(
                  'Tight Spacing',
                  Icons.vertical_align_center,
                ),
                _buildAdaptiveItem('Touch Targets', Icons.touch_app),
              ],
            ),
          );
        } else {
          // Larger screen: Card grid
          return GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            children: [
              _buildAdaptiveGridItem('Desktop', Icons.desktop_windows),
              _buildAdaptiveGridItem('Hover', Icons.mouse),
              _buildAdaptiveGridItem('Keyboard', Icons.keyboard),
              _buildAdaptiveGridItem('Click', Icons.open_in_full),
            ],
          );
        }
      },
    );
  }

  Widget _buildAdaptiveItem(String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.green.shade800),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: Colors.green.shade900,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdaptiveGridItem(String label, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.green.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.green.shade800, size: 32),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: Colors.green.shade900,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
