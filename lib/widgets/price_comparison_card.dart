import 'package:flutter/material.dart';

import '../models/store_price.dart';
import '../theme/app_theme.dart';

class PriceComparisonCard extends StatelessWidget {
  final StorePrice storePrice;
  final bool isCheapest;

  const PriceComparisonCard({
    super.key,
    required this.storePrice,
    this.isCheapest = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: isCheapest
              ? const Color(0xFFE6F5EC)
              : const Color(0xFFEAF2FC),
          child: Icon(
            isCheapest ? Icons.check_circle : Icons.store,
            color: isCheapest ? AppTheme.secondaryGreen : AppTheme.primaryBlue,
          ),
        ),
        title: Text(
          storePrice.storeName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          isCheapest ? 'Cheapest available price' : 'Recorded store price',
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '₱${storePrice.price.toStringAsFixed(2)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: isCheapest ? AppTheme.secondaryGreen : Colors.black87,
              ),
            ),
            if (isCheapest)
              const Text(
                'BEST PRICE',
                style: TextStyle(
                  color: AppTheme.secondaryGreen,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
