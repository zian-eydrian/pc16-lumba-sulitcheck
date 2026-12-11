import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/storage_service.dart';
import '../models/comparison_record.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/summary_card.dart';
import 'add_edit_product_screen.dart';
import 'products_screen.dart';
import 'compare_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double get totalSavings {
    return comparisonHistory.fold(0, (total, record) => total + record.savings);
  }

  String? _imageForProduct(String productId) {
    for (final product in sampleProducts) {
      if (product.id == productId) {
        return product.imagePath;
      }
    }
    return null;
  }

  Future<void> _openAddProduct() async {
    final result = await Navigator.push<Product>(
      context,
      MaterialPageRoute(builder: (_) => const AddEditProductScreen()),
    );

    if (!mounted || result == null) return;

    setState(() {
      sampleProducts.add(result);
    });

    await StorageService.saveProducts();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Product saved successfully!')),
    );
  }

  Future<void> _openProducts() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProductsScreen()),
    );

    if (mounted) setState(() {});
  }

  Future<void> _openCompare() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CompareScreen()),
    );

    if (mounted) setState(() {});
  }

  Future<void> _openHistory() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HistoryScreen()),
    );

    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final recentComparisons = comparisonHistory.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.shopping_bag_rounded),
            SizedBox(width: 8),
            Text('SulitCheck', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(onPressed: _openHistory, icon: const Icon(Icons.history)),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {});
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hello, Shopper!',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text(
                'Compare prices and shop smarter.',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.savings, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          'Total Potential Savings',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '₱${totalSavings.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      comparisonHistory.isEmpty
                          ? 'Save your first price comparison!'
                          : 'Based on your saved comparisons.',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: SummaryCard(
                      title: 'Products',
                      value: '${sampleProducts.length}',
                      icon: Icons.shopping_bag,
                      color: AppTheme.primaryBlue,
                      onTap: _openProducts,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SummaryCard(
                      title: 'Comparisons',
                      value: '${comparisonHistory.length}',
                      icon: Icons.compare_arrows,
                      color: AppTheme.secondaryGreen,
                      onTap: _openHistory,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              const Text(
                'Quick Actions',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: _actionCard(
                      Icons.add_shopping_cart,
                      'Add Product',
                      AppTheme.primaryBlue,
                      _openAddProduct,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _actionCard(
                      Icons.compare_arrows,
                      'Compare Prices',
                      AppTheme.secondaryGreen,
                      _openCompare,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Recent Comparisons',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: _openHistory,
                    child: const Text('View All'),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              if (recentComparisons.isEmpty)
                _emptyComparisons()
              else
                ...recentComparisons.map(_comparisonCard),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              setState(() {});
              break;
            case 1:
              _openProducts();
              break;
            case 2:
              _openCompare();
              break;
            case 3:
              _openHistory();
              break;
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Products',
          ),
          NavigationDestination(
            icon: Icon(Icons.compare_arrows),
            label: 'Compare',
          ),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }

  Widget _actionCard(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              Icon(icon, color: color, size: 30),
              const SizedBox(height: 8),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _comparisonCard(ComparisonRecord record) {
    final imagePath = _imageForProduct(record.productId);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: imagePath == null
            ? const CircleAvatar(
                backgroundColor: Color(0xFFEAF2FC),
                child: Icon(Icons.shopping_bag, color: AppTheme.primaryBlue),
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  imagePath,
                  width: 50,
                  height: 50,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.shopping_bag,
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ),
        title: Text(
          record.productName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('Cheapest: ${record.cheapestStore}'),
        trailing: Text(
          '₱${record.lowestPrice.toStringAsFixed(2)}',
          style: const TextStyle(
            color: AppTheme.secondaryGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
        onTap: _openHistory,
      ),
    );
  }

  Widget _emptyComparisons() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Icon(Icons.compare_arrows, size: 45, color: Colors.grey),
          const SizedBox(height: 12),
          const Text(
            'No Comparisons Yet',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'Compare store prices to see your results here.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: _openCompare,
            icon: const Icon(Icons.compare_arrows),
            label: const Text('Start Comparing'),
          ),
        ],
      ),
    );
  }
}
