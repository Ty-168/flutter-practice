import 'package:flutter/material.dart';
import 'package:flutter_practice/widgets/info_card.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Shop',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.shopping_cart, color: Colors.white),
          onPressed: () {
            // option 1: go explicitly to profile route
            Navigator.pushNamed(context, '/profile');

            // option 2 (better if you came from profile): just go back
            // Navigator.pop(context);
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            InfoCard(
              title: 'Wireless Headphone',
              description:
                  'Bluetooth wireless headphone with noise cancellation',
              price: 99,
              image:
                  'https://imgs.search.brave.com/cj8UIAO2rX7gwVLuY0Dio_WI-5y9mlosez_hFtzfge8/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90My5m/dGNkbi5uZXQvanBn/LzA1LzI2LzQ2Lzgy/LzM2MF9GXzUyNjQ2/ODI5NF94UVpZazdU/VWNrMnpwaklaUTlS/djRsZWVGZlRNc01y/SS5qcGc',
            ),
            SizedBox(height: 16),
            InfoCard(
              title: 'iPhone 15 Pro',
              description: 'The latest iPhone',
              price: 199,
              image:
                  'https://imgs.search.brave.com/mg7gEiNrkr_Pm5F2MTWJok9vhHqEpwZG-XvzyEdi0ms/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93d3cu/YXBwbGUuY29tL25l/d3Nyb29tL2ltYWdl/cy8yMDIzLzA5L2Fw/cGxlLXVudmVpbHMt/aXBob25lLTE1LXBy/by1hbmQtaXBob25l/LTE1LXByby1tYXgv/YXJ0aWNsZS9BcHBs/ZS1pUGhvbmUtMTUt/UHJvLWxpbmV1cC1j/b2xvci1saW5ldXAt/MjMwOTEyX2JpZy5q/cGcubGFyZ2UuanBn',
            ),
          ],
        ),
      ),
    );
  }
}
