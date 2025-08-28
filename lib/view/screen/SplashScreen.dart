import 'package:flutter/material.dart';
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  void checkLoginStatus() {
    Timer(Duration(seconds: 3), () {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // إذا المستخدم مسجل دخول بالفعل
        // يمكنك وضع شرط للتفريق بين مدرس وطالب حسب البريد أو أي علامة
        if (user.email!.contains('@student.com')) {
          Navigator.pushReplacementNamed(context, '/homeStudent');
        } else {
          Navigator.pushReplacementNamed(context, '/homeTeacher');
        }
      } else {
        // إذا لم يكن هناك مستخدم مسجل دخول
        Navigator.pushReplacementNamed(context, '/selection');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF8BB82C),
      body: Center(
        child: Text(
          "تطبيق مدرستي",
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
