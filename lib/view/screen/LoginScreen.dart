
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          SizedBox(height: 20),
          Image.asset('images/logo.png'),
            Text('مدرستي', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF215C9D))),
            SizedBox(height: 10),
            Text('مرحباً بك في تطبيق مدرستي'),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/selection');
              },
              
              child: Text('تسجيل الدخول', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF8BB82C), // لون الزر
                padding: EdgeInsets.symmetric(horizontal: 90, vertical: 15),
                textStyle: TextStyle(fontSize: 18),
              ),
              
            ),
          ],
          
        ),
      ),
    );
  }
}
