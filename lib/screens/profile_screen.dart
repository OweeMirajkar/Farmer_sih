import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 80, color: Colors.green),
            Text("Krishna", style: TextStyle(fontSize: 24)),
            Text("Chili Farmer | Telangana"),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: Text("Edit Profile"),
            ),
          ],
        ),
      ),
    );
  }
}