import 'package:flutter/material.dart';

/// Template Development Guide
/// Shows how to create reusable UI templates
class TemplateDevelopmentScreen extends StatelessWidget {
  const TemplateDevelopmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Template Development'),
        backgroundColor: Colors.indigo.shade700,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _Introduction(),
          const SizedBox(height: 24),
          const _WhatIsTemplate(),
          const SizedBox(height: 24),
          const _BuildProcess(),
          const SizedBox(height: 24),
          const _TemplateTypes(),
          const SizedBox(height: 24),
          const _BestPractices(),
          const SizedBox(height: 24),
          const _ExampleTemplate(),
        ],
      ),
    );
  }
}

class _Introduction extends StatelessWidget {
  const _Introduction();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.palette, size: 32, color: Colors.indigo.shade700),
                const SizedBox(width: 12),
                Text(
                  'UI Template Development',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Learn how to build professional, reusable Flutter UI templates that you can sell or reuse in multiple projects.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}

class _WhatIsTemplate extends StatelessWidget {
  const _WhatIsTemplate();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What is a UI Template?',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildFeatureItem(
                  Icons.build,
                  'Reusable Components',
                  'Pre-built widgets you can customize',
                ),
                const Divider(),
                _buildFeatureItem(
                  Icons.design_services,
                  'Complete UI Kits',
                  'Full screen designs ready to use',
                ),
                const Divider(),
                _buildFeatureItem(
                  Icons.palette,
                  'Themed Design',
                  'Consistent colors, fonts, and styles',
                ),
                const Divider(),
                _buildFeatureItem(
                  Icons.code,
                  'Clean Code',
                  'Well-structured and documented',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.indigo.shade700),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BuildProcess extends StatelessWidget {
  const _BuildProcess();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Build Process',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        ..._buildSteps(),
      ],
    );
  }

  List<Widget> _buildSteps() {
    return [
      _buildStep(
        '1',
        'Define Theme',
        'Choose colors, typography, and spacing',
        Icons.palette_outlined,
      ),
      const SizedBox(height: 16),
      _buildStep(
        '2',
        'Create Components',
        'Build reusable widgets (buttons, cards, etc.)',
        Icons.widgets_outlined,
      ),
      const SizedBox(height: 16),
      _buildStep(
        '3',
        'Design Screens',
        'Combine components into complete screens',
        Icons.phone_android_outlined,
      ),
      const SizedBox(height: 16),
      _buildStep(
        '4',
        'Document Everything',
        'Add comments and usage instructions',
        Icons.description_outlined,
      ),
      const SizedBox(height: 16),
      _buildStep(
        '5',
        'Test & Polish',
        'Ensure quality and responsiveness',
        Icons.check_circle_outline,
      ),
    ];
  }

  Widget _buildStep(
    String number,
    String title,
    String description,
    IconData icon,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.indigo.shade100,
                shape: BoxShape.circle,
              ),
              child: Center(child: Icon(icon, color: Colors.indigo.shade700)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$number. $title',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TemplateTypes extends StatelessWidget {
  const _TemplateTypes();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Template Types',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        const _TemplateTypeCard(
          title: 'Authentication Templates',
          description: 'Login, Signup, Forgot Password screens',
          icon: Icons.lock_outline,
          examples: ['Login UI', 'Signup UI', 'OTP Verification'],
        ),
        const SizedBox(height: 12),
        const _TemplateTypeCard(
          title: 'E-Commerce Templates',
          description: 'Product lists, carts, checkout flows',
          icon: Icons.shopping_cart_outlined,
          examples: ['Product Grid', 'Shopping Cart', 'Checkout'],
        ),
        const SizedBox(height: 12),
        const _TemplateTypeCard(
          title: 'Dashboard Templates',
          description: 'Data visualization and admin panels',
          icon: Icons.dashboard_outlined,
          examples: ['Analytics Dashboard', 'Admin Panel', 'Data Tables'],
        ),
      ],
    );
  }
}

class _TemplateTypeCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final List<String> examples;

  const _TemplateTypeCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.examples,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.indigo.shade700, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: examples.map((e) {
                return Chip(
                  label: Text(e),
                  labelStyle: const TextStyle(fontSize: 12),
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _BestPractices extends StatelessWidget {
  const _BestPractices();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Best Practices',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              _buildPractice('✓ Keep it Simple', 'Start with basic designs'),
              const Divider(),
              _buildPractice('✓ Be Consistent', 'Use same design language'),
              const Divider(),
              _buildPractice(
                '✓ Make it Customizable',
                'Easy to modify colors/texts',
              ),
              const Divider(),
              _buildPractice('✓ Document Well', 'Add comments and README'),
              const Divider(),
              _buildPractice(
                '✓ Test Responsively',
                'Works on all screen sizes',
              ),
              const Divider(),
              _buildPractice(
                '✓ Follow Platform Guidelines',
                'Material/Cupertino',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPractice(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class _ExampleTemplate extends StatelessWidget {
  const _ExampleTemplate();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Example Template',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.phone_iphone,
                        size: 64,
                        color: Colors.indigo.shade700,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Login Screen Template',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(width: 8),
                        Text('Email input field'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(width: 8),
                        Text('Password input field'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(width: 8),
                        Text('Login button'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
