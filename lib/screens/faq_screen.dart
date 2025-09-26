import 'package:flutter/material.dart';
import '../theme.dart';

class FAQScreen extends StatelessWidget {
  final List<Map<String, String>> faqs = [
    {"q": "How to reduce pesticide usage?", "a": "Use organic alternatives like neem oil."},
    {"q": "How to improve soil health?", "a": "Add compost and rotate crops."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Offline FAQs")),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          return Card(
            child: ExpansionTile(
              leading: Icon(Icons.help, color: AppTheme.primaryGreen),
              title: Text(faqs[index]["q"]!),
              children: [
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(faqs[index]["a"]!),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}