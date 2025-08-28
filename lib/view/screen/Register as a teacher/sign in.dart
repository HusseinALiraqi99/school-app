import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Signintc extends StatefulWidget {
  const Signintc({super.key});

  @override
  State<Signintc> createState() => _SignintcState();
}

class _SignintcState extends State<Signintc> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _loginTeacher() async {
    try {
      // تسجيل الدخول باستخدام البريد وكلمة المرور
      await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      // الانتقال لصفحة الأستاذ بعد نجاح تسجيل الدخول
      Navigator.pushReplacementNamed(context, '/homeTeacher'); // للمدرس
    } on FirebaseAuthException catch (e) {
      // عرض رسالة الخطأ للمستخدم
      String message = '';
      if (e.code == 'user-not-found') {
        message = 'المستخدم غير موجود';
      } else if (e.code == 'wrong-password') {
        message = 'كلمة المرور خاطئة';
      } else {
        message = e.message ?? 'حدث خطأ غير معروف';
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (e) {
      // خطأ عام
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('حدث خطأ: ${e.toString()}')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              SizedBox(
                width: 100,
                height: 100,
                child: Image.asset('images/logo.png'),
              ),
              SizedBox(height: 20),
              Text(
                'مدرستي',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF215C9D),
                ),
              ),
              SizedBox(height: 10),
              Text('تسجيل الدخول بصفة استاذ', style: TextStyle(fontSize: 16)),
              SizedBox(height: 30),

              // البريد الإلكتروني
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 10,
                ),
                child: TextField(
                  controller: emailController,
                  textDirection: TextDirection.rtl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'البريد الالكتروني',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
              ),

              // كلمة المرور
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 10,
                ),
                child: TextField(
                  controller: passwordController,
                  textDirection: TextDirection.rtl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'كلمة المرور',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
              ),

              Text(
                'اذا لم يكن لديك حساب اعمل تسجيل',
                style: TextStyle(fontSize: 14),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/signuptc');
                },
                child: Text(
                  'انشاء حساب',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF215C9D),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 20),

              // زر تسجيل الدخول
              ElevatedButton(
                onPressed: _loginTeacher,
                child: Text(
                  'تسجيل الدخول',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF8BB82C),
                  padding: EdgeInsets.symmetric(horizontal: 90, vertical: 15),
                  textStyle: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
