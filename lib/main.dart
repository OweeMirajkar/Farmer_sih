// import 'package:farmer_advisory_app/screens/login_screen.dart';
// import 'package:flutter/material.dart';
// import 'theme.dart';
// import 'screens/home_screen.dart';
// import 'screens/advisory_screen.dart';
// import 'screens/schemes_screen.dart';
// import 'screens/profile_screen.dart';
// import 'screens/query_screen.dart';
// import 'screens/language_screen.dart';
// import 'screens/market_screen.dart';
// import 'screens/onboarding_screen.dart';

// void main() {
//   runApp(FarmerAdvisoryApp());
// }

// class FarmerAdvisoryApp extends StatelessWidget {
//   const FarmerAdvisoryApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: "Farmer Advisory",
//       theme: AppTheme.lightTheme,
//       debugShowCheckedModeBanner: false,
//       home: MainNavigation(),
//     );
//   }
// }

// class MainNavigation extends StatefulWidget {
//   const MainNavigation({super.key});

//   @override
//   State<MainNavigation> createState() => _MainNavigationState();
// }

// class _MainNavigationState extends State<MainNavigation> {
//   int _currentIndex = 0;

//   final screens = [
//     HomeScreen(),
//     QueryScreen(),
//     AdvisoryScreen(),
//     SchemesScreen(),
//     ProfileScreen(),
//     LanguageScreen(),
//     OnboardingScreen(),
//     MarketScreen(),
//     LoginScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: screens[_currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         currentIndex: _currentIndex,
//         selectedItemColor: AppTheme.accentOrange,
//         unselectedItemColor: Colors.grey,
//         onTap: (index) => setState(() => _currentIndex = index),
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(icon: Icon(Icons.mic), label: "Query"),
//           BottomNavigationBarItem(icon: Icon(Icons.agriculture), label: "Advisory"),
//           BottomNavigationBarItem(icon: Icon(Icons.account_balance), label: "Schemes"),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/onboarding_screen.dart';

void main() {
  runApp(FarmerAdvisoryApp());
}

class FarmerAdvisoryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Agri expert",
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: OnboardingScreen(), // 👈 Start here
    );
  }
}