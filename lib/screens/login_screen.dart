import 'package:flutter/material.dart';
import '../theme.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController aadhaarController = TextEditingController();

  bool showOtpField = false;
  bool isSignup = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isSignup ? "Sign Up" : "Login")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isSignup) ...[
              Text("Name", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              TextField(
                controller: nameController,
                decoration: InputDecoration(border: OutlineInputBorder(), hintText: "Your Name"),
              ),
              SizedBox(height: 15),
              Text("Aadhaar (optional)", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              TextField(
                controller: aadhaarController,
                decoration: InputDecoration(border: OutlineInputBorder(), hintText: "XXXX-XXXX-XXXX"),
              ),
              SizedBox(height: 20),
            ],
            Text("Phone Number", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "e.g. 9876543210",
              ),
            ),
            SizedBox(height: 20),
            if (showOtpField) ...[
              Text("OTP", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(border: OutlineInputBorder(), hintText: "123456"),
              ),
              SizedBox(height: 20),
            ],
            ElevatedButton(
              onPressed: () {
                if (!showOtpField) {
                  setState(() => showOtpField = true);
                } else {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                }
              },
              child: Text(showOtpField ? "Verify OTP" : "Send OTP"),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {
                setState(() {
                  isSignup = !isSignup;
                  showOtpField = false;
                });
              },
              child: Text(
                isSignup ? "Already have an account? Login" : "New user? Sign Up",
                style: TextStyle(color: AppTheme.accentOrange),
              ),
            )
          ],
        ),
      ),
    );
  }
}