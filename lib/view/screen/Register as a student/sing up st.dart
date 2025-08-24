import 'package:flutter/material.dart';

class singupst extends StatelessWidget {
  const singupst({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50), // مسافة من الأعلى
            SizedBox(
              width: 100, // عرض الصورة
              height: 100, // ارتفاع الصورة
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
            Text('انشاء حساب بصفة طالب', style: TextStyle(fontSize: 16)),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
                vertical: 10.0,
              ),
              child: TextField(
                textDirection: TextDirection.rtl,
                keyboardType:
                    TextInputType.emailAddress, // نوع لوحة المفاتيح للبريد
                decoration: InputDecoration(
                  labelText: 'الاسم الثلاثي',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      10,
                    ), // حواف دائرية خفيفة
                  ),
                  prefixIcon: Icon(Icons.input), // أيقونة قبل النص
                ),
              ),
              
            ),
            SizedBox(height: 10),
             
             Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
                vertical: 10.0,
              ),
              child: TextField(
                textDirection: TextDirection.rtl,
                keyboardType:
                    TextInputType.emailAddress, // نوع لوحة المفاتيح للبريد
                decoration: InputDecoration(
                  labelText: 'البريد الالكتروني',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      10,
                    ), // حواف دائرية خفيفة
                  ),
                  prefixIcon: Icon(Icons.email), // أيقونة قبل النص
                ),
              ),
              
            ),
            
             SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
                vertical: 10.0,
              ),
              child: TextField(
                textDirection: TextDirection.rtl,
                obscureText: true, // إخفاء النص لكلمة المرور
                decoration: InputDecoration(
                  labelText: 'كلمة المرور',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      10,
                    ), // حواف دائرية خفيفة
                  ),
                  prefixIcon: Icon(Icons.lock), // أيقونة قبل النص
                ),
              ),
            ),
            Text('اذا كان لديك حساب اعمل', style: TextStyle(fontSize: 14)),
            TextButton(onPressed: (){
              Navigator.pushNamed(context, '/signinst');
            },
            child: Text(' تسجيل دخول', style: TextStyle(fontSize: 16, color: Color(0xFF215C9D), fontWeight: FontWeight.bold),)
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: (

              ) {
                Navigator.pushReplacementNamed(context, '/homeStudent');
              },
              
              child: Text(' انشاء حساب', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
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
