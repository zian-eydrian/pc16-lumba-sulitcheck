import 'package:flutter/material.dart';

import '../models/product.dart';
import '../models/store_price.dart';

class AddEditProductScreen extends StatefulWidget {
  final Product? product;

  const AddEditProductScreen({super.key, this.product});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();

  final List<String> categories = [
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

  late final TextEditingController nameController;
  late final TextEditingController storeController;
  late final TextEditingController priceController;

  String? selectedCategory;

  @override
  void initState() {
    super.initState();

    final product = widget.product;

    nameController = TextEditingController(text: product?.name ?? '');

    storeController = TextEditingController(
      text: product?.prices.isNotEmpty == true
          ? product!.prices.first.storeName
          : '',
    );

    priceController = TextEditingController(
      text: product?.prices.isNotEmpty == true
          ? product!.prices.first.price.toString()
          : '',
    );

    if (product != null && categories.contains(product.category)) {
      selectedCategory = product.category;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    storeController.dispose();
    priceController.dispose();
    super.dispose();
  }

  void saveProduct() {
    if (!_formKey.currentState!.validate()) return;

    final oldProduct = widget.product;
    final price = double.parse(priceController.text.trim());

    final prices = oldProduct == null
        ? <StorePrice>[]
        : oldProduct.prices.map((item) {
            return StorePrice(
              id: item.id,
              storeName: item.storeName,
              price: item.price,
              dateRecorded: item.dateRecorded,
            );
          }).toList();

    final newStorePrice = StorePrice(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      storeName: storeController.text.trim(),
      price: price,
      dateRecorded: DateTime.now(),
    );

    if (prices.isEmpty) {
      prices.add(newStorePrice);
    } else {
      prices[0] = newStorePrice;
    }

    final savedProduct = Product(
      id: oldProduct?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      category: selectedCategory!,
      prices: prices,
    );

    Navigator.pop(context, savedProduct);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Product' : 'Add Product',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Product Information',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Product Name',
                  prefixIcon: Icon(Icons.shopping_bag),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a product name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Product Category',
                  prefixIcon: Icon(Icons.category),
                ),
                hint: const Text('Select a category'),
                items: categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select a category';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              TextFormField(
                controller: storeController,
                decoration: const InputDecoration(
                  labelText: 'Store Name',
                  prefixIcon: Icon(Icons.store),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a store name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              TextFormField(
                controller: priceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Price (PHP)',
                  prefixIcon: Icon(Icons.payments),
                  prefixText: '₱ ',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a price';
                  }

                  final price = double.tryParse(value.trim());

                  if (price == null || !price.isFinite || price <= 0) {
                    return 'Enter a valid price greater than zero';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: saveProduct,
                  icon: const Icon(Icons.save),
                  label: Text(isEditing ? 'Update Product' : 'Save Product'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
