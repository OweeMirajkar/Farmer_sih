import 'package:flutter/material.dart';
import '../theme.dart';
import 'login_screen.dart';

class LanguageScreen extends StatelessWidget {
  final List<String> languages = [
    "English",
    "हिन्दी (Hindi)",
    "తెలుగు (Telugu)",
    "मराठी (Marathi)",
    "മലയാളം (Malayalam)",
    "தமிழ் (Tamil)",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Choose Language")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.language, size: 80, color: AppTheme.accentOrange),
            SizedBox(height: 20),
            Text(
              "Select your preferred language",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: languages.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Icon(Icons.flag, color: AppTheme.primaryGreen),
                      title: Text(languages[index]),
                      onTap: () {
                        // TODO: store selected language in app state
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => LoginScreen()),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}