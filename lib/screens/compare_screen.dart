import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/storage_service.dart';
import '../models/product.dart';
import '../models/store_price.dart';
import '../models/comparison_record.dart';
import '../theme/app_theme.dart';
import '../widgets/price_comparison_card.dart';

class CompareScreen extends StatefulWidget {
  const CompareScreen({super.key});

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  Product? selectedProduct;

  @override
  void initState() {
    super.initState();

    if (sampleProducts.isNotEmpty) {
      selectedProduct = sampleProducts.first;
    }
  }

  Future<void> addStorePrice() async {
    final product = selectedProduct;
    if (product == null) return;

    final storeController = TextEditingController();
    final priceController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Store Price'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: storeController,
                  decoration: const InputDecoration(
                    labelText: 'Store Name',
                    prefixIcon: Icon(Icons.store),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter a store name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: priceController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Price (PHP)',
                    prefixText: '₱ ',
                  ),
                  validator: (value) {
                    final price = double.tryParse(value?.trim() ?? '');

                    if (price == null || !price.isFinite || price <= 0) {
                      return 'Enter a valid price';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, true);
                }
              },
              child: const Text('Add Price'),
            ),
          ],
        );
      },
    );

    if (!mounted) {
      storeController.dispose();
      priceController.dispose();
      return;
    }

    if (result == true) {
      final newPrice = StorePrice(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        storeName: storeController.text.trim(),
        price: double.parse(priceController.text.trim()),
        dateRecorded: DateTime.now(),
      );

      setState(() {
        product.addPrice(newPrice);
      });

      try {
        await StorageService.saveProducts();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Store price saved successfully!')),
        );
      } catch (error) {
        if (!mounted) return;

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Unable to save price: $error')));
      }
    }

    storeController.dispose();
    priceController.dispose();
  }

  Future<void> saveComparison() async {
    final product = selectedProduct;

    if (product == null || product.prices.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add prices from at least two stores first.'),
        ),
      );
      return;
    }

    final record = ComparisonRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      productId: product.id,
      productName: product.name,
      category: product.category,
      prices: product.prices.map((item) {
        return StorePrice(
          id: item.id,
          storeName: item.storeName,
          price: item.price,
          dateRecorded: item.dateRecorded,
        );
      }).toList(),
      comparedAt: DateTime.now(),
    );

    setState(() {
      comparisonHistory.insert(0, record);
    });

    try {
      await StorageService.saveHistory();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Comparison saved permanently!')),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        comparisonHistory.removeWhere((item) => item.id == record.id);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to save comparison: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = selectedProduct;

    final sortedPrices = product == null ? <StorePrice>[] : [...product.prices]
      ..sort((a, b) => a.price.compareTo(b.price));

    final canCompare = sortedPrices.length >= 2;
    final lowestPrice = canCompare ? sortedPrices.first.price : 0.0;
    final highestPrice = canCompare ? sortedPrices.last.price : 0.0;
    final savings = highestPrice - lowestPrice;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Compare Prices',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: sampleProducts.isEmpty
          ? const Center(child: Text('Add a product before comparing prices.'))
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      const Text(
                        'Find the Best Price',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Compare prices from different stores.',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 24),
                      DropdownButtonFormField<Product>(
                        key: ValueKey(product?.id),
                        initialValue: product,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Select Product',
                          prefixIcon: Icon(Icons.shopping_bag),
                        ),
                        items: sampleProducts.map((item) {
                          return DropdownMenuItem(
                            value: item,
                            child: Text(
                              item.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedProduct = value;
                          });
                        },
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Store Prices',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: addStorePrice,
                            icon: const Icon(Icons.add),
                            label: const Text('Add Store'),
                          ),
                        ],
                      ),
                      ...sortedPrices.asMap().entries.map((entry) {
                        return PriceComparisonCard(
                          storePrice: entry.value,
                          isCheapest: canCompare && entry.key == 0,
                        );
                      }),
                      if (canCompare) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Cheapest Available Price',
                                style: TextStyle(color: Colors.white70),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '₱${lowestPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Highest price: ₱${highestPrice.toStringAsFixed(2)}',
                                style: const TextStyle(color: Colors.white70),
                              ),
                              const Divider(color: Colors.white30),
                              const Text(
                                'Potential Savings',
                                style: TextStyle(color: Colors.white70),
                              ),
                              Text(
                                '₱${savings.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: canCompare ? saveComparison : null,
                        icon: const Icon(Icons.save),
                        label: const Text('Save Comparison'),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
