import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Signuptc extends StatefulWidget {
  const Signuptc({super.key});

  @override
  State<Signuptc> createState() => _SignuptcState();
}

class _SignuptcState extends State<Signuptc> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _signupTeacher() async {
    try {
      // إنشاء الحساب في Firebase
      await _auth.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      // بعد نجاح التسجيل ننتقل لصفحة الأستاذ
      Navigator.pushReplacementNamed(context, '/homeTeacher'); // للمدرس
    } catch (e) {
      // إذا حدث خطأ
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("خطأ: ${e.toString()}")));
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
              Text('انشاء حساب بصفة استاذ', style: TextStyle(fontSize: 16)),
              SizedBox(height: 30),

              // الاسم الثلاثي
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 10,
                ),
                child: TextField(
                  controller: nameController,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    labelText: 'الاسم الثلاثي',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.input),
                  ),
                ),
              ),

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

              Text('اذا كان لديك حساب اعمل', style: TextStyle(fontSize: 14)),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/signintc');
                },
                child: Text(
                  ' تسجيل دخول',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF215C9D),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 20),

              // زر إنشاء الحساب
              ElevatedButton(
                onPressed: _signupTeacher,
                child: Text(
                  ' انشاء حساب',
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
