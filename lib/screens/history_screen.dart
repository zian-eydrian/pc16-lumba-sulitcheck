import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/comparison_record.dart';
import '../theme/app_theme.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final records = comparisonHistory;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Shopping History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: records.isEmpty
          ? _emptyHistory()
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Previous Comparisons',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  'Review your saved shopping comparisons.',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                const SizedBox(height: 20),
                _summaryCard(records.length),
                const SizedBox(height: 20),
                ...records.map(_historyCard),
              ],
            ),
    );
  }

  Widget _summaryCard(int total) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryBlue,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.history, color: Colors.white, size: 38),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Saved Comparisons',
                style: TextStyle(color: Colors.white70),
              ),
              Text(
                '$total',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _historyCard(ComparisonRecord record) {
    final sortedPrices = [...record.prices]
      ..sort((a, b) => a.price.compareTo(b.price));

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              record.productName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            Text(record.category, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            Text(
              'Compared on: ${_formatDate(record.comparedAt)}',
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const Divider(height: 24),
            const Text(
              'Store Price Results',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...sortedPrices.map((item) {
              final isCheapest = item.price == record.lowestPrice;

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Icon(
                      isCheapest ? Icons.check_circle : Icons.store,
                      size: 19,
                      color: isCheapest ? AppTheme.secondaryGreen : Colors.grey,
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(item.storeName)),
                    Text(
                      '₱${item.price.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isCheapest
                            ? AppTheme.secondaryGreen
                            : Colors.black87,
                      ),
                    ),
                    if (isCheapest) ...[
                      const SizedBox(width: 6),
                      const Text(
                        'CHEAPEST',
                        style: TextStyle(
                          color: AppTheme.secondaryGreen,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Potential Savings',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  '₱${record.savings.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: AppTheme.secondaryGreen,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              'Cheapest store: ${record.cheapestStore}',
              style: const TextStyle(
                color: AppTheme.secondaryGreen,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyHistory() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.history, size: 70, color: Colors.grey),
            const SizedBox(height: 16),
            const Text(
              'No Comparison History Yet',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Compare at least two store prices and save your comparison to see it here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$month/$day/${date.year}';
  }
}
