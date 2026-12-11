class StorePrice {
  final String id;
  String storeName;
  double price;
  DateTime dateRecorded;

  StorePrice({
    required this.id,
    required this.storeName,
    required this.price,
    required this.dateRecorded,
  });

  void updatePrice(double newPrice) {
    price = newPrice;
    dateRecorded = DateTime.now();
  }

  // Convert store price into JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'storeName': storeName,
      'price': price,
      'dateRecorded': dateRecorded.toIso8601String(),
    };
  }

  // Convert JSON back into a store price.
  factory StorePrice.fromJson(Map<String, dynamic> json) {
    return StorePrice(
      id: json['id'] as String,
      storeName: json['storeName'] as String,
      price: (json['price'] as num).toDouble(),
      dateRecorded: DateTime.parse(json['dateRecorded'] as String),
    );
  }
}
