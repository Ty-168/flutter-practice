import 'package:flutter/material.dart';
import 'package:flutter_practice/widgets/list_title.dart';
import 'package:flutter_practice/widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart),
              title: Text('Shop'),
              onTap: () {
                Navigator.pushNamed(context, '/product');
              },
            ),
          ],
        ),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Hello, Student! 👋',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Here\'s your overview',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ),

          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Courses',
                  value: 5,
                  icon: Icons.book,
                  color: Colors.blue,
                  description: 'Enrolled',
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: StatCard(
                  title: 'Assignments',
                  value: 3,
                  icon: Icons.assignment,
                  color: Colors.orange,
                  description: 'Due this week',
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Column(
            children: [
              ListTitle(
                title: 'Data Structures',
                subtitle: 'Next assignment due in 3 days',
                icons: Icons.book,
                color: Colors.green,
              ),
              ListTitle(
                title: 'Mobile Development',
                subtitle: 'Next assignment due in 5 days',
                icons: Icons.phone_android,
                color: Colors.purple,
              ),
              ListTitle(
                title: 'Setting',
                subtitle: 'Configure your preferences',
                icons: Icons.settings,
                color: Colors.black,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
