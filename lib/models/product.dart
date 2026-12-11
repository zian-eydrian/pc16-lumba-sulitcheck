import 'store_price.dart';

class Product {
  final String id;
  String name;
  String category;
  List<StorePrice> prices;
  String? imagePath;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.prices,
    this.imagePath,
  });

  double? get lowestPrice {
    if (prices.isEmpty) return null;

    return prices.map((item) => item.price).reduce((a, b) => a < b ? a : b);
  }

  double? get highestPrice {
    if (prices.isEmpty) return null;

    return prices.map((item) => item.price).reduce((a, b) => a > b ? a : b);
  }

  double get potentialSavings {
    if (prices.length < 2) return 0;

    return highestPrice! - lowestPrice!;
  }

  void addPrice(StorePrice newPrice) {
    prices.add(newPrice);
  }

  void removePrice(String priceId) {
    prices.removeWhere((item) => item.id == priceId);
  }

  // Convert product into JSON for permanent storage.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'prices': prices.map((item) => item.toJson()).toList(),
      'imagePath': imagePath,
    };
  }

  // Restore product and its image after restarting the app.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      prices: (json['prices'] as List<dynamic>)
          .map(
            (item) =>
                StorePrice.fromJson(Map<String, dynamic>.from(item as Map)),
          )
          .toList(),
      imagePath: json['imagePath'] as String?,
    );
  }
}
