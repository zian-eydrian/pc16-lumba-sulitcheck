import '../models/product.dart';
import '../models/store_price.dart';
import '../models/comparison_record.dart';

// Default products for SulitCheck.
final List<Product> sampleProducts = [
  Product(
    id: 'P001',
    name: 'Cooking Oil - 1 Liter',
    category: 'Groceries',
    imagePath: null,
    prices: [
      StorePrice(
        id: 'SP001',
        storeName: 'SM',
        price: 105,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP002',
        storeName: 'Puregold',
        price: 95,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP003',
        storeName: 'Robinsons',
        price: 110,
        dateRecorded: DateTime.now(),
      ),
    ],
  ),
  Product(
    id: 'P002',
    name: 'Rice - 1 Kilogram',
    category: 'Groceries',
    imagePath: null,
    prices: [
      StorePrice(
        id: 'SP004',
        storeName: 'SM',
        price: 55,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP005',
        storeName: 'Puregold',
        price: 52,
        dateRecorded: DateTime.now(),
      ),
    ],
  ),
  Product(
    id: 'P003',
    name: 'Laundry Detergent',
    category: 'Cleaning Supplies',
    imagePath: 'assets/images/surf.png',
    prices: [
      StorePrice(
        id: 'SP006',
        storeName: 'SM',
        price: 52,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP007',
        storeName: 'Puregold',
        price: 48,
        dateRecorded: DateTime.now(),
      ),
    ],
  ),
  Product(
    id: 'P004',
    name: 'Piattos Cheese',
    category: 'Snacks',
    imagePath: 'assets/images/piattos.png',
    prices: [
      StorePrice(
        id: 'SP008',
        storeName: 'SM',
        price: 20,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP009',
        storeName: 'Puregold',
        price: 18,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP010',
        storeName: 'Robinsons',
        price: 21,
        dateRecorded: DateTime.now(),
      ),
    ],
  ),
  Product(
    id: 'P005',
    name: 'Lucky Me! Pancit Canton',
    category: 'Groceries',
    imagePath: 'assets/images/lucky_me.png',
    prices: [
      StorePrice(
        id: 'SP011',
        storeName: 'SM',
        price: 17,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP012',
        storeName: 'Puregold',
        price: 15,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP013',
        storeName: 'Robinsons',
        price: 18,
        dateRecorded: DateTime.now(),
      ),
    ],
  ),
  Product(
    id: 'P006',
    name: 'Oishi Prawn Crackers',
    category: 'Snacks',
    imagePath: 'assets/images/oishi.png',
    prices: [
      StorePrice(
        id: 'SP014',
        storeName: 'SM',
        price: 14,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP015',
        storeName: 'Puregold',
        price: 12,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP016',
        storeName: 'Robinsons',
        price: 15,
        dateRecorded: DateTime.now(),
      ),
    ],
  ),
  Product(
    id: 'P007',
    name: 'Bear Brand Milk',
    category: 'Dairy',
    imagePath: 'assets/images/bear_brand.png',
    prices: [
      StorePrice(
        id: 'SP017',
        storeName: 'SM',
        price: 15,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP018',
        storeName: 'Puregold',
        price: 14,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP019',
        storeName: 'Robinsons',
        price: 16,
        dateRecorded: DateTime.now(),
      ),
    ],
  ),
  Product(
    id: 'P008',
    name: 'Surf Detergent',
    category: 'Cleaning Supplies',
    imagePath: 'assets/images/surf.png',
    prices: [
      StorePrice(
        id: 'SP020',
        storeName: 'SM',
        price: 12,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP021',
        storeName: 'Puregold',
        price: 10,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP022',
        storeName: 'Robinsons',
        price: 13,
        dateRecorded: DateTime.now(),
      ),
    ],
  ),
  Product(
    id: 'P009',
    name: '555 Tuna',
    category: 'Groceries',
    imagePath: 'assets/images/tuna.png',
    prices: [
      StorePrice(
        id: 'SP023',
        storeName: 'SM',
        price: 35,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP024',
        storeName: 'Puregold',
        price: 32,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'SP025',
        storeName: 'Robinsons',
        price: 36,
        dateRecorded: DateTime.now(),
      ),
    ],
  ),
];

// Demo comparison history.
final List<ComparisonRecord> demoComparisonRecords = [
  ComparisonRecord(
    id: 'DEMO001',
    productId: 'P004',
    productName: 'Piattos Cheese',
    category: 'Snacks',
    prices: [
      StorePrice(
        id: 'DEMO_SP001',
        storeName: 'SM',
        price: 20,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'DEMO_SP002',
        storeName: 'Puregold',
        price: 18,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'DEMO_SP003',
        storeName: 'Robinsons',
        price: 21,
        dateRecorded: DateTime.now(),
      ),
    ],
    comparedAt: DateTime.now(),
  ),
  ComparisonRecord(
    id: 'DEMO002',
    productId: 'P005',
    productName: 'Lucky Me! Pancit Canton',
    category: 'Groceries',
    prices: [
      StorePrice(
        id: 'DEMO_SP004',
        storeName: 'SM',
        price: 17,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'DEMO_SP005',
        storeName: 'Puregold',
        price: 15,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'DEMO_SP006',
        storeName: 'Robinsons',
        price: 18,
        dateRecorded: DateTime.now(),
      ),
    ],
    comparedAt: DateTime.now(),
  ),
  ComparisonRecord(
    id: 'DEMO003',
    productId: 'P006',
    productName: 'Oishi Prawn Crackers',
    category: 'Snacks',
    prices: [
      StorePrice(
        id: 'DEMO_SP007',
        storeName: 'SM',
        price: 14,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'DEMO_SP008',
        storeName: 'Puregold',
        price: 12,
        dateRecorded: DateTime.now(),
      ),
      StorePrice(
        id: 'DEMO_SP009',
        storeName: 'Robinsons',
        price: 15,
        dateRecorded: DateTime.now(),
      ),
    ],
    comparedAt: DateTime.now(),
  ),
];

// Shared application history.
final List<ComparisonRecord> comparisonHistory = [];
