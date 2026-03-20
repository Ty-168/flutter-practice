import 'package:flutter/material.dart';
import 'package:flutter_practice/pages/dashboard_screen.dart';
import 'package:flutter_practice/pages/product_card.dart';
import 'package:flutter_practice/pages/profile_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        colorSchemeSeed: const Color(0xff6750a4),
      ),
      initialRoute: '/dashboard',
      routes: {
        '/profile': (context) => const ProfileCard(),
        '/product': (context) => const ProductCard(),
        '/dashboard': (context) => const DashboardScreen(),
      },
    );
  }
}
