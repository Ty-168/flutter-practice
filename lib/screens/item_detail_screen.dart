import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/catalog_data.dart';
import '../models/catalog_item.dart';
import '../models/checkout_result.dart';

class ItemDetailScreen extends StatelessWidget {
  const ItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  CatalogItem? _findItem() {
    for (final item in catalogItems) {
      if (item.id == itemId) {
        return item;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final item = _findItem();
    if (item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Item')),
        body: const _ItemStateMessage(
          icon: Icons.search_off,
          title: 'Item not found',
          message: 'Try a different item id.',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.subtitle, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Text(
              'A premium accessory built for everyday use with a focus on comfort and durability.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Text(
                  '\$${item.price.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 16),
                FilledButton.icon(
                  onPressed: () async {
                    final result = await context.push<CheckoutResult>(
                      '/checkout?itemId=${item.id}',
                    );

                    if (!context.mounted || result == null) return;

                    final message = result.success
                        ? 'Checkout confirmed for ${item.title}.'
                        : 'Checkout cancelled.';

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(message)));
                  },
                  icon: const Icon(Icons.credit_card),
                  label: const Text('Checkout'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemStateMessage extends StatelessWidget {
  const _ItemStateMessage({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            Text(title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              message,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
