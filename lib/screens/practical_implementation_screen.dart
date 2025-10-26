import 'package:flutter/material.dart';
import '../utils/responsive_helper.dart';

/// Practical implementation showing real-world responsive design patterns
class PracticalImplementationScreen extends StatelessWidget {
  const PracticalImplementationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Practical Implementation'),
        backgroundColor: Colors.teal.shade700,
      ),
      body: const ResponsiveProductCard(),
    );
  }
}

/// Example: Product card that adapts to screen size
class ResponsiveProductCard extends StatelessWidget {
  const ResponsiveProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveHelper.isMobile(context)
        ? _MobileProductLayout()
        : ResponsiveHelper.isTablet(context)
        ? _TabletProductLayout()
        : _DesktopProductLayout();
  }
}

/// Mobile: Stacked layout
class _MobileProductLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildHeader('Mobile Product Layout', context),
        const SizedBox(height: 24),
        _buildProductCard(context),
        const SizedBox(height: 24),
        _buildDetailsSection(context),
        const SizedBox(height: 24),
        _buildActions(context),
      ],
    );
  }
}

/// Tablet: Side-by-side layout
class _TabletProductLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _buildHeader('Tablet Product Layout', context),
                const SizedBox(height: 24),
                _buildProductCard(context),
              ],
            ),
          ),
        ),
        const VerticalDivider(),
        Expanded(
          flex: 1,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailsSection(context),
                const SizedBox(height: 24),
                _buildActions(context),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Desktop: Three-column layout with sidebar
class _DesktopProductLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Sidebar
        SizedBox(
          width: 200,
          child: Container(
            color: Colors.teal.shade50,
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Navigation',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildNavItem('Home', Icons.home),
                _buildNavItem('Products', Icons.inventory_2),
                _buildNavItem('About', Icons.info),
              ],
            ),
          ),
        ),
        const VerticalDivider(),
        // Main content
        Expanded(
          flex: 2,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader('Desktop Product Layout', context),
                const SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildProductCard(context)),
                    const SizedBox(width: 24),
                    Expanded(child: _buildDetailsSection(context)),
                  ],
                ),
              ],
            ),
          ),
        ),
        const VerticalDivider(),
        // Actions panel
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.grey.shade50,
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Quick Actions',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildActions(context),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavItem(String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [Icon(icon, size: 20), const SizedBox(width: 8), Text(label)],
      ),
    );
  }
}

// Shared widgets
Widget _buildHeader(String title, BuildContext context) {
  final fontSize = ResponsiveHelper.getResponsiveFontSize(
    context,
    mobile: 20,
    tablet: 24,
    desktop: 28,
  );

  return Text(
    title,
    style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold),
  );
}

Widget _buildProductCard(BuildContext context) {
  return Container(
    padding: ResponsiveHelper.isMobile(context)
        ? const EdgeInsets.all(16)
        : const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade300),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image placeholder
        Container(
          width: double.infinity,
          height: ResponsiveHelper.isMobile(context) ? 200 : 300,
          decoration: BoxDecoration(
            color: Colors.teal.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.image,
            size: ResponsiveHelper.isMobile(context) ? 64 : 96,
            color: Colors.teal.shade300,
          ),
        ),
        const SizedBox(height: 16),
        ResponsiveText(
          text: 'Premium Product Name',
          mobile: 18,
          tablet: 20,
          desktop: 24,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ResponsiveText(
          text: '\$99.99',
          mobile: 24,
          tablet: 28,
          desktop: 32,
          style: TextStyle(
            color: Colors.teal.shade700,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: List.generate(
            5,
            (index) => Icon(Icons.star, color: Colors.amber, size: 20),
          ),
        ),
      ],
    ),
  );
}

Widget _buildDetailsSection(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Product Details',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _buildDetailRow('Brand', 'Premium Brand'),
        _buildDetailRow('Model', '2024 Edition'),
        _buildDetailRow('Color', 'Multiple'),
        _buildDetailRow('Material', 'High Quality'),
      ],
    ),
  );
}

Widget _buildDetailRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade600)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    ),
  );
}

Widget _buildActions(BuildContext context) {
  final buttonHeight = ResponsiveHelper.isMobile(context) ? 48.0 : 52.0;

  return Column(
    children: [
      SizedBox(
        width: double.infinity,
        height: buttonHeight,
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.shopping_cart),
          label: const Text('Add to Cart'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal.shade700,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      const SizedBox(height: 12),
      SizedBox(
        width: double.infinity,
        height: buttonHeight,
        child: OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.favorite_border),
          label: const Text('Add to Wishlist'),
          style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    ],
  );
}
