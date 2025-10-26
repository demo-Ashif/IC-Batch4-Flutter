import 'package:flutter/material.dart';
import 'screens/responsive_example_screen.dart';
import 'screens/responsive_vs_adaptive_screen.dart';
import 'screens/figma_to_flutter_example.dart';
import 'screens/practical_implementation_screen.dart';
import 'screens/theming_example_screen.dart';
import 'screens/template_development_screen.dart';
import 'screens/template_selling_screen.dart';

/// Main screen with navigation to all examples
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Responsive Design'),
        backgroundColor: Colors.deepOrange,
      ),
      body: const _ExampleList(),
    );
  }
}

class _ExampleList extends StatelessWidget {
  const _ExampleList();

  @override
  Widget build(BuildContext context) {
    final examples = [
      _ExampleItem(
        title: 'Responsive Design Example',
        description:
            'Learn how to create layouts that adapt to different screen sizes',
        icon: Icons.phone_android,
        color: Colors.blue,
        screen: const ResponsiveExampleScreen(),
      ),
      _ExampleItem(
        title: 'Responsive vs Adaptive',
        description:
            'Understand the difference between responsive and adaptive design',
        icon: Icons.compare_arrows,
        color: Colors.purple,
        screen: const ResponsiveVsAdaptiveScreen(),
      ),
      _ExampleItem(
        title: 'Figma to Flutter Guide',
        description:
            'Step-by-step process of converting designs to Flutter code',
        icon: Icons.design_services,
        color: Colors.orange,
        screen: const FigmaToFlutterScreen(),
      ),
      _ExampleItem(
        title: 'Practical Implementation',
        description: 'Real-world example of a responsive product card',
        icon: Icons.shopping_cart,
        color: Colors.teal,
        screen: const PracticalImplementationScreen(),
      ),
      _ExampleItem(
        title: 'Basic Theming',
        description: 'Learn theme configuration, colors, and typography',
        icon: Icons.palette,
        color: Colors.purple,
        screen: const ThemingExampleScreen(),
      ),
      _ExampleItem(
        title: 'Template Development',
        description: 'Create reusable UI templates and component libraries',
        icon: Icons.design_services,
        color: Colors.indigo,
        screen: const TemplateDevelopmentScreen(),
      ),
      _ExampleItem(
        title: 'Selling Templates',
        description: 'Monetize your templates on marketplaces',
        icon: Icons.attach_money,
        color: Colors.green,
        screen: const TemplateSellingScreen(),
      ),
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: examples.length,
      itemBuilder: (context, index) {
        final example = examples[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _ExampleCard(item: example),
        );
      },
    );
  }
}

class _ExampleItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Widget screen;

  const _ExampleItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.screen,
  });
}

class _ExampleCard extends StatelessWidget {
  final _ExampleItem item;

  const _ExampleCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => item.screen),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, size: 40, color: item.color),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey.shade400,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
