import 'package:flutter/material.dart';
import '../theme.dart';

class MarketScreen extends StatelessWidget {
  final List<Map<String, dynamic>> prices = [
    {"crop": "Chili", "price": 8000},
    {"crop": "Wheat", "price": 2200},
    {"crop": "Rice", "price": 3200},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Market Prices")),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: prices.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.trending_up, color: AppTheme.accentOrange),
              title: Text(prices[index]["crop"]!),
              subtitle: Text("₹ ${prices[index]["price"]}/quintal"),
            ),
          );
        },
      ),
    );
  }
}