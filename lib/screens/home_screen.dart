import 'package:flutter/material.dart';
import '../theme.dart';
import 'query_screen.dart';
import 'advisory_screen.dart';
import 'schemes_screen.dart';
import 'market_screen.dart';
import 'faq_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Farmer Dashboard")),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Card(
            elevation: 4,
            child: ListTile(
              leading: Icon(Icons.cloud, color: AppTheme.accentOrange, size: 32),
              title: Text("Weather Today"),
              subtitle: Text("Sunny, 32°C | Rain chance 20%"),
            ),
          ),
          SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            childAspectRatio: 1.2,
            children: [
              _quickButton(context, Icons.mic, "Ask Query", QueryScreen()),
              _quickButton(context, Icons.notifications, "Advisories", AdvisoryScreen()),
              _quickButton(context, Icons.account_balance, "Schemes", SchemesScreen()),
              _quickButton(context, Icons.trending_up, "Market Prices", MarketScreen()),
            ],
          ),
          SizedBox(height: 16),
          Card(
            color: Colors.orange.shade50,
            child: ListTile(
              leading: Icon(Icons.notification_important, color: AppTheme.primaryGreen),
              title: Text("2 Pest Alerts for Chili Crop"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AdvisoryScreen()),
                );
              },
            ),
          ),
          SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.help, color: AppTheme.accentOrange),
              title: Text("Offline FAQs"),
              subtitle: Text("View answers without internet"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FAQScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickButton(BuildContext context, IconData icon, String label, Widget page) {
    return Card(
      elevation: 3,
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => page));
        },
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: AppTheme.primaryGreen),
              SizedBox(height: 8),
              Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}