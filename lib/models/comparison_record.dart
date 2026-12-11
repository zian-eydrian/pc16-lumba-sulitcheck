import 'store_price.dart';

class ComparisonRecord {
  final String id;
  final String productId;
  final String productName;
  final String category;
  final List<StorePrice> prices;
  final DateTime comparedAt;

  ComparisonRecord({
    required this.id,
    required this.productId,
    required this.productName,
    required this.category,
    required this.prices,
    required this.comparedAt,
  });

  double get lowestPrice {
    if (prices.isEmpty) return 0;

    return prices.map((item) => item.price).reduce((a, b) => a < b ? a : b);
  }

  double get highestPrice {
    if (prices.isEmpty) return 0;

    return prices.map((item) => item.price).reduce((a, b) => a > b ? a : b);
  }

  double get savings => highestPrice - lowestPrice;

  String get cheapestStore {
    if (prices.isEmpty) return 'Not available';

    final cheapest = prices.reduce((a, b) => a.price <= b.price ? a : b);

    return cheapest.storeName;
  }

  // Convert comparison into JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'category': category,
      'prices': prices.map((item) => item.toJson()).toList(),
      'comparedAt': comparedAt.toIso8601String(),
    };
  }

  // Convert JSON back into a comparison.
  factory ComparisonRecord.fromJson(Map<String, dynamic> json) {
    return ComparisonRecord(
      id: json['id'] as String,
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      category: json['category'] as String,
      prices: (json['prices'] as List<dynamic>)
          .map(
            (item) =>
                StorePrice.fromJson(Map<String, dynamic>.from(item as Map)),
          )
          .toList(),
      comparedAt: DateTime.parse(json['comparedAt'] as String),
    );
  }
}
