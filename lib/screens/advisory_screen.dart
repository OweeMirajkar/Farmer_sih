import 'package:flutter/material.dart';
import '../theme.dart';

class AdvisoryScreen extends StatelessWidget {
  AdvisoryScreen({super.key});

  final List<Map<String, String>> advisories = [
    {"crop": "Chili", "advice": "Spray neem oil to reduce pests."},
    {"crop": "Wheat", "advice": "Irrigate every 10 days in summer."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Advisory & ROI")),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: advisories.length,
        itemBuilder: (context, index) {
          return ExpansionTile(
            leading: Icon(Icons.agriculture, color: AppTheme.accentOrange),
            title: Text(advisories[index]["crop"]!),
            children: [
              Padding(
                padding: EdgeInsets.all(12),
                child: Text(advisories[index]["advice"]!),
              ),
            ],
          );
        },
      ),
    );
  }
}