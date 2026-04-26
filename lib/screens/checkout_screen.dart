import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/catalog_data.dart';
import '../models/catalog_item.dart';
import '../models/checkout_result.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context) {
    final item = catalogItems.firstWhere(
      (item) => item.id == itemId,
      orElse: () => const CatalogItem(
        id: '',
        title: 'Item not found',
        subtitle: '',
        price: 0,
      ),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              'Confirm your order to complete the checkout flow.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const Spacer(),
            Row(
              children: [
                OutlinedButton(
                  onPressed: () => context.pop(
                    CheckoutResult(itemId: itemId, success: false),
                  ),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: () => context.pop(
                    CheckoutResult(itemId: itemId, success: true),
                  ),
                  child: const Text('Confirm'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
