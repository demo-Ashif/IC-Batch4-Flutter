import 'package:flutter/material.dart';

/// This screen demonstrates the Figma to Flutter conversion process
/// Shows practical examples of implementing design specs
class FigmaToFlutterScreen extends StatelessWidget {
  const FigmaToFlutterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Figma to Flutter Guide'),
        backgroundColor: Colors.orange.shade700,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return constraints.maxWidth < 600
              ? const MobileFigmaExample()
              : const DesktopFigmaExample();
        },
      ),
    );
  }
}

/// Mobile version of Figma example
class MobileFigmaExample extends StatelessWidget {
  const MobileFigmaExample({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSectionTitle('Figma to Flutter Conversion'),
        const SizedBox(height: 16),
        _buildConversionSteps(),
        const SizedBox(height: 24),
        _buildSectionTitle('Step 1: Analyze Design'),
        const SizedBox(height: 8),
        _buildDesignAnalysis(),
        const SizedBox(height: 16),
        _buildSectionTitle('Step 2: Extract Specifications'),
        const SizedBox(height: 8),
        _buildSpecExtraction(),
        const SizedBox(height: 16),
        _buildSectionTitle('Step 3: Create Structure'),
        const SizedBox(height: 8),
        _buildStructureExample(),
      ],
    );
  }
}

/// Desktop version of Figma example
class DesktopFigmaExample extends StatelessWidget {
  const DesktopFigmaExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.all(24),
            child: const SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Figma to Flutter Conversion Process',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 24),
                  _StepByStepGuide(),
                ],
              ),
            ),
          ),
        ),
        const VerticalDivider(width: 2),
        Expanded(
          flex: 1,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: Colors.orange.shade50),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Best Practices',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                _BestPracticesList(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Step by step guide widget
class _StepByStepGuide extends StatelessWidget {
  const _StepByStepGuide();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildConversionSteps(),
        const SizedBox(height: 32),
        _buildFigmaDesignCard(),
        const SizedBox(height: 16),
        _buildFlutterImplementationCard(),
      ],
    );
  }
}

/// Best practices list
class _BestPracticesList extends StatelessWidget {
  const _BestPracticesList();

  @override
  Widget build(BuildContext context) {
    final practices = [
      'Use responsive widgets\n(SingleChildScrollView, Column, Row)',
      'Extract reusable components',
      'Define color schemes in theme',
      'Use proper spacing constants',
      'Test on multiple screen sizes',
      'Use LayoutBuilder for breakpoints',
      'Consider accessibility (WCAG)',
      'Optimize performance',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: practices.map((practice) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.check_circle, color: Colors.orange.shade700, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(practice, style: const TextStyle(fontSize: 14)),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// Helper widgets
Widget _buildSectionTitle(String title) {
  return Text(
    title,
    style: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.orange,
    ),
  );
}

Widget _buildConversionSteps() {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.orange.shade50,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Conversion Steps:',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _buildStep('1️⃣', 'Analyze Figma design and identify components'),
        _buildStep('2️⃣', 'Extract colors, fonts, spacing, and breakpoints'),
        _buildStep('3️⃣', 'Plan widget structure and hierarchy'),
        _buildStep('4️⃣', 'Implement responsive layouts'),
        _buildStep('5️⃣', 'Test across different screen sizes'),
        _buildStep('6️⃣', 'Refine and optimize'),
      ],
    ),
  );
}

Widget _buildStep(String emoji, String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 18)),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ],
    ),
  );
}

Widget _buildDesignAnalysis() {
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
          'Analyze:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        _buildAnalysisItem('Layout structure'),
        _buildAnalysisItem('Component hierarchy'),
        _buildAnalysisItem('Spacing system'),
        _buildAnalysisItem('Color palette'),
        _buildAnalysisItem('Typography scale'),
        _buildAnalysisItem('Breakpoints'),
      ],
    ),
  );
}

Widget _buildAnalysisItem(String item) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(
      children: [
        Icon(Icons.arrow_right, size: 16, color: Colors.orange.shade700),
        const SizedBox(width: 4),
        Text(item, style: const TextStyle(fontSize: 14)),
      ],
    ),
  );
}

Widget _buildSpecExtraction() {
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
          'Extract from Figma:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        _buildSpecItem('Padding: 16px, 24px, 32px'),
        _buildSpecItem('Font sizes: 14px, 16px, 18px, 24px'),
        _buildSpecItem('Border radius: 8px, 12px, 16px'),
        _buildSpecItem('Colors: Primary, Secondary, Background'),
        _buildSpecItem('Grid: 12 columns, 8px gutter'),
      ],
    ),
  );
}

Widget _buildSpecItem(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.orange,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 14)),
      ],
    ),
  );
}

Widget _buildStructureExample() {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Widget Hierarchy:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          'Scaffold',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Text('  ├─ AppBar', style: TextStyle(fontSize: 14)),
        Text(
          '  └─ Body',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Text('     ├─ Container (padding)', style: TextStyle(fontSize: 14)),
        Text('     │  └─ Column', style: TextStyle(fontSize: 14)),
        Text('     │     ├─ Text (title)', style: TextStyle(fontSize: 14)),
        Text(
          '     │     ├─ SizedBox (spacing)',
          style: TextStyle(fontSize: 14),
        ),
        Text('     │     ├─ Card', style: TextStyle(fontSize: 14)),
        Text('     │     │  └─ ListTile', style: TextStyle(fontSize: 14)),
        Text('     │     └─ ElevatedButton', style: TextStyle(fontSize: 14)),
      ],
    ),
  );
}

Widget _buildFigmaDesignCard() {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.blue.shade50,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.blue.shade300),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.design_services, color: Colors.blue, size: 24),
            SizedBox(width: 8),
            Text(
              'Figma Design',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 12),
        Text('📐 Frame: 375x812 (iPhone 13)', style: TextStyle(fontSize: 14)),
        Text('🎨 Primary: #FF6B35', style: TextStyle(fontSize: 14)),
        Text('📏 Padding: 16px', style: TextStyle(fontSize: 14)),
        Text('✨ Font: Roboto, 16px', style: TextStyle(fontSize: 14)),
      ],
    ),
  );
}

Widget _buildFlutterImplementationCard() {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.green.shade50,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.green.shade300),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.code, color: Colors.green, size: 24),
            SizedBox(width: 8),
            Text(
              'Flutter Implementation',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 12),
        Text(
          'Scaffold() → Container(width: 375)',
          style: TextStyle(fontSize: 14),
        ),
        Text('Colors.orange.shade700', style: TextStyle(fontSize: 14)),
        Text('EdgeInsets.all(16)', style: TextStyle(fontSize: 14)),
        Text('TextStyle(fontSize: 16)', style: TextStyle(fontSize: 14)),
      ],
    ),
  );
}
