import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/storage_service.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';
import 'add_edit_product_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String searchQuery = '';
  String selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'Groceries',
    'Snacks',
    'Beverages',
    'Household',
    'Personal Care',
    'Cleaning Supplies',
    'Dairy',
    'Frozen Foods',
    'School Supplies',
    'Electronics',
    'Other',
  ];

  List<Product> get filteredProducts {
    return sampleProducts.where((product) {
      final matchesSearch = product.name.toLowerCase().contains(
        searchQuery.toLowerCase(),
      );

      final matchesCategory =
          selectedCategory == 'All' || product.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  Future<void> addProduct() async {
    final result = await Navigator.push<Product>(
      context,
      MaterialPageRoute(builder: (_) => const AddEditProductScreen()),
    );

    if (!mounted || result == null) return;

    setState(() {
      sampleProducts.add(result);
    });

    try {
      await StorageService.saveProducts();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product saved successfully!')),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to save product: $error')));
    }
  }

  Future<void> editProduct(Product product) async {
    final result = await Navigator.push<Product>(
      context,
      MaterialPageRoute(builder: (_) => AddEditProductScreen(product: product)),
    );

    if (!mounted || result == null) return;

    setState(() {
      final index = sampleProducts.indexWhere((item) => item.id == product.id);

      if (index != -1) {
        sampleProducts[index] = result;
      }
    });

    try {
      await StorageService.saveProducts();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product updated successfully!')),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to save changes: $error')));
    }
  }

  Future<void> deleteProduct(Product product) async {
    final index = sampleProducts.indexWhere((item) => item.id == product.id);

    if (index == -1) return;

    setState(() {
      sampleProducts.removeAt(index);
    });

    try {
      await StorageService.saveProducts();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} deleted.'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () async {
              setState(() {
                sampleProducts.insert(
                  index.clamp(0, sampleProducts.length),
                  product,
                );
              });

              await StorageService.saveProducts();
            },
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        sampleProducts.insert(index.clamp(0, sampleProducts.length), product);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to delete product: $error')),
      );
    }
  }

  void showProductDetails(Product product) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(product.name),
        content: Text(
          'Category: ${product.category}\n'
          'Stores: ${product.prices.length}\n'
          'Lowest price: ${product.lowestPrice == null ? "N/A" : "₱${product.lowestPrice!.toStringAsFixed(2)}"}\n'
          'Highest price: ${product.highestPrice == null ? "N/A" : "₱${product.highestPrice!.toStringAsFixed(2)}"}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleProducts = filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Products',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = categories[index];
                final selected = selectedCategory == category;

                return ChoiceChip(
                  label: Text(category),
                  selected: selected,
                  selectedColor: AppTheme.primaryBlue,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : Colors.black87,
                  ),
                  onSelected: (_) {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: visibleProducts.isEmpty
                ? const Center(child: Text('No products found.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: visibleProducts.length,
                    itemBuilder: (context, index) {
                      final product = visibleProducts[index];

                      return ProductCard(
                        product: product,
                        onTap: () => editProduct(product),
                        onLongPress: () => showProductDetails(product),
                        onDelete: () => deleteProduct(product),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addProduct,
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
    );
  }
}
