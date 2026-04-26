import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'screens/catalog_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/item_detail_screen.dart';
import 'screens/profile_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(path: '/', redirect: (context, state) => '/home'),
        GoRoute(
          path: '/home',
          builder: (context, state) => const CatalogScreen(),
          routes: [
            GoRoute(
              path: 'item/:id',
              builder: (context, state) {
                final id = state.pathParameters['id'] ?? '';
                return ItemDetailScreen(itemId: id);
              },
            ),
          ],
        ),
        GoRoute(
          path: '/checkout',
          builder: (context, state) {
            final itemId = state.uri.queryParameters['itemId'] ?? '';
            return CheckoutScreen(itemId: itemId);
          },
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Adaptive UI & Navigation Lab',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
