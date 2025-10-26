import 'package:flutter/material.dart';

/// Template Selling Guide
/// Shows how to monetize your Flutter templates
class TemplateSellingScreen extends StatelessWidget {
  const TemplateSellingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selling Templates'),
        backgroundColor: Colors.green.shade700,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _Introduction(),
          const SizedBox(height: 24),
          const _Marketplaces(),
          const SizedBox(height: 24),
          const _PricingStrategy(),
          const SizedBox(height: 24),
          const _MarketingTips(),
          const SizedBox(height: 24),
          const _ProductPresentation(),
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
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade50, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.account_balance_wallet,
                    size: 40,
                    color: Colors.green.shade700,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Monetize Your Templates',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Turn your Flutter templates into passive income. Learn how to package, price, and sell your UI templates effectively.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Marketplaces extends StatelessWidget {
  const _Marketplaces();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Popular Marketplaces',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        _buildMarketplaceCard(
          'CodeCanyon',
          'Envatos marketplace for code and templates',
          Icons.shopping_bag,
          'Most popular, high traffic',
        ),
        const SizedBox(height: 12),
        _buildMarketplaceCard(
          'Gumroad',
          'Easy digital product selling',
          Icons.store,
          'Simple setup, low fees',
        ),
        const SizedBox(height: 12),
        _buildMarketplaceCard(
          'Etsy Digital',
          'Creative marketplace',
          Icons.create,
          'Great for UI kits',
        ),
        const SizedBox(height: 12),
        _buildMarketplaceCard(
          'Etsy Digital',
          'Your own website',
          Icons.language,
          'Full control, no fees',
        ),
      ],
    );
  }

  Widget _buildMarketplaceCard(
    String title,
    String description,
    IconData icon,
    String benefit,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.green.shade700),
            ),
            const SizedBox(width: 16),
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
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      benefit,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green.shade700,
                      ),
                    ),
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

class _PricingStrategy extends StatelessWidget {
  const _PricingStrategy();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pricing Strategy',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              _buildPriceCategory(
                'Single Component',
                '\$5 - \$15',
                'One specific UI element',
                ['Button UI', 'Card Design', 'Navigation'],
              ),
              const Divider(),
              _buildPriceCategory(
                'Screen Template',
                '\$15 - \$50',
                'Complete screen design',
                ['Login Screen', 'Dashboard', 'Profile'],
              ),
              const Divider(),
              _buildPriceCategory(
                'Full UI Kit',
                '\$50 - \$300',
                'Multiple screens',
                ['Complete App UI', 'E-Commerce Kit', 'Admin Template'],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.amber),
          ),
          child: Row(
            children: [
              Icon(Icons.lightbulb_outline, color: Colors.amber.shade700),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Tip: Start with lower prices to build reputation, then increase gradually',
                  style: TextStyle(color: Colors.amber.shade900),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceCategory(
    String title,
    String price,
    String description,
    List<String> examples,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                price,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.green.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(description),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: examples.map((e) {
              return Chip(
                label: Text(e, style: const TextStyle(fontSize: 12)),
                visualDensity: VisualDensity.compact,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _MarketingTips extends StatelessWidget {
  const _MarketingTips();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Marketing Tips',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        const _MarketingTipCard(
          number: '1',
          title: 'Great Screenshots',
          description: 'Show your template in the best light',
        ),
        const SizedBox(height: 12),
        const _MarketingTipCard(
          number: '2',
          title: 'Demo Video',
          description: 'Create a short walkthrough video',
        ),
        const SizedBox(height: 12),
        const _MarketingTipCard(
          number: '3',
          title: 'Clear Description',
          description: 'List all features and use cases',
        ),
        const SizedBox(height: 12),
        const _MarketingTipCard(
          number: '4',
          title: 'Social Media',
          description: 'Share on Twitter, LinkedIn, Reddit',
        ),
      ],
    );
  }
}

class _MarketingTipCard extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _MarketingTipCard({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  number,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade700,
                  ),
                ),
              ),
            ),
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

class _ProductPresentation extends StatelessWidget {
  const _ProductPresentation();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Product Presentation',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '✓ What to Include',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildPresentationItem(
                        'High-quality screenshots',
                        Icons.image,
                      ),
                      const Divider(),
                      _buildPresentationItem(
                        'Demo video or GIF',
                        Icons.play_circle_outline,
                      ),
                      const Divider(),
                      _buildPresentationItem('Feature list', Icons.checklist),
                      const Divider(),
                      _buildPresentationItem(
                        'Usage documentation',
                        Icons.description,
                      ),
                      const Divider(),
                      _buildPresentationItem(
                        'Responsive preview',
                        Icons.phone_android,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.rocket_launch, color: Colors.green.shade700),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Remember: Quality screenshots and demos are your best sales tools!',
                  style: TextStyle(color: Colors.green.shade900),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPresentationItem(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.green.shade700),
          const SizedBox(width: 12),
          Text(text),
        ],
      ),
    );
  }
}
