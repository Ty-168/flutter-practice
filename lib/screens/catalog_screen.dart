import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/catalog_data.dart';
import '../models/catalog_item.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  CatalogLoadMode _mode = CatalogLoadMode.data;
  late Future<List<CatalogItem>> _future;

  @override
  void initState() {
    super.initState();
    _future = _loadCatalog();
  }

  Future<List<CatalogItem>> _loadCatalog() {
    if (_mode == CatalogLoadMode.error) {
      return Future<List<CatalogItem>>.delayed(
        const Duration(milliseconds: 600),
        () => throw StateError('Failed to load catalog'),
      );
    }

    if (_mode == CatalogLoadMode.empty) {
      return Future<List<CatalogItem>>.delayed(
        const Duration(milliseconds: 600),
        () => <CatalogItem>[],
      );
    }

    if (_mode == CatalogLoadMode.loading) {
      return Future<List<CatalogItem>>.delayed(
        const Duration(seconds: 2),
        () => catalogItems,
      );
    }

    return Future<List<CatalogItem>>.value(catalogItems);
  }

  void _setMode(CatalogLoadMode mode) {
    setState(() {
      _mode = mode;
      _future = _loadCatalog();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 720;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            tooltip: 'Profile',
            onPressed: () => context.push('/profile'),
            icon: const Icon(Icons.person_outline),
          ),
          PopupMenuButton<CatalogLoadMode>(
            tooltip: 'Catalog states',
            initialValue: _mode,
            onSelected: _setMode,
            itemBuilder: (context) => const [
              PopupMenuItem(value: CatalogLoadMode.data, child: Text('Data')),
              PopupMenuItem(
                value: CatalogLoadMode.loading,
                child: Text('Loading'),
              ),
              PopupMenuItem(value: CatalogLoadMode.empty, child: Text('Empty')),
              PopupMenuItem(value: CatalogLoadMode.error, child: Text('Error')),
            ],
          ),
        ],
      ),
      body: FutureBuilder<List<CatalogItem>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const _CatalogStateMessage(
              icon: Icons.hourglass_top,
              title: 'Loading catalog',
              message: 'Fetching the latest items…',
            );
          }

          if (snapshot.hasError) {
            return _CatalogStateMessage(
              icon: Icons.error_outline,
              title: 'Something went wrong',
              message: snapshot.error.toString(),
            );
          }

          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return const _CatalogStateMessage(
              icon: Icons.inbox_outlined,
              title: 'No items found',
              message: 'Try again later or change the filter.',
            );
          }

          final crossAxisCount = isWide ? 2 : 1;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: isWide ? 2.6 : 3.2,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return _CatalogCard(
                item: item,
                onTap: () => context.go('/home/item/${item.id}'),
              );
            },
          );
        },
      ),
    );
  }
}

class _CatalogStateMessage extends StatelessWidget {
  const _CatalogStateMessage({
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

class _CatalogCard extends StatelessWidget {
  const _CatalogCard({required this.item, required this.onTap});

  final CatalogItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(
                  Icons.shopping_bag,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(item.subtitle, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
              Text(
                '\$${item.price.toStringAsFixed(0)}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
