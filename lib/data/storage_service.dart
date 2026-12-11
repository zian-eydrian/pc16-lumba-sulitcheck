import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/product.dart';
import '../models/comparison_record.dart';
import 'sample_data.dart';

class StorageService {
  static const String _productsKey = 'sulitcheck_products';
  static const String _historyKey = 'sulitcheck_history';

  static final SharedPreferencesAsync _preferences = SharedPreferencesAsync();

  static Future<void> loadData() async {
    try {
      final productsJson = await _preferences.getString(_productsKey);

      final historyJson = await _preferences.getString(_historyKey);

      if (productsJson != null) {
        final List<dynamic> decodedProducts =
            jsonDecode(productsJson) as List<dynamic>;

        final loadedProducts = decodedProducts.map((item) {
          return Product.fromJson(Map<String, dynamic>.from(item as Map));
        }).toList();

        // Preserve existing user products and add missing demo products.
        final existingIds = loadedProducts.map((product) => product.id).toSet();

        for (final demoProduct in sampleProducts) {
          if (!existingIds.contains(demoProduct.id)) {
            loadedProducts.add(demoProduct);
          }
        }

        sampleProducts
          ..clear()
          ..addAll(loadedProducts);

        // Save the merged catalog.
        await saveProducts();
      } else {
        await saveProducts();
      }

      if (historyJson != null) {
        final List<dynamic> decodedHistory =
            jsonDecode(historyJson) as List<dynamic>;

        final loadedHistory = decodedHistory.map((item) {
          return ComparisonRecord.fromJson(
            Map<String, dynamic>.from(item as Map),
          );
        }).toList();

        comparisonHistory
          ..clear()
          ..addAll(loadedHistory);
      } else {
        comparisonHistory
          ..clear()
          ..addAll(demoComparisonRecords);

        await saveHistory();
      }
    } catch (error) {
      throw FormatException('Unable to load SulitCheck data: $error');
    }
  }

  static Future<void> saveProducts() async {
    final encodedProducts = jsonEncode(
      sampleProducts.map((item) => item.toJson()).toList(),
    );

    await _preferences.setString(_productsKey, encodedProducts);
  }

  static Future<void> saveHistory() async {
    final encodedHistory = jsonEncode(
      comparisonHistory.map((item) => item.toJson()).toList(),
    );

    await _preferences.setString(_historyKey, encodedHistory);
  }

  static Future<void> saveAll() async {
    await saveProducts();
    await saveHistory();
  }
}
