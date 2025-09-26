import 'package:flutter/material.dart';
import '../theme.dart';

class SchemesScreen extends StatelessWidget {
  final List<String> schemes = [
    "PM-Kisan Income Support",
    "Pradhan Mantri Fasal Bima Yojana",
    "Soil Health Card Scheme",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Government Schemes")),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(schemes[index]),
              trailing: Icon(Icons.bookmark_border, color: AppTheme.primaryGreen),
            ),
          );
        },
      ),
    );
  }
}