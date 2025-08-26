import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:school_app/cubit/AuthCubit.dart';
import 'package:school_app/view/screen/Home/StudentHomePage.dart';
import 'package:school_app/view/screen/Home/TeacherHomePage.dart';
import 'package:school_app/view/screen/LoginScreen.dart';
import 'package:school_app/view/screen/Register%20as%20a%20student/sing%20in%20st.dart';
import 'package:school_app/view/screen/Register%20as%20a%20student/sing%20up%20st.dart';
import 'package:school_app/view/screen/Register%20as%20a%20teacher/sign%20in.dart';
import 'package:school_app/view/screen/Register%20as%20a%20teacher/sign%20up.dart';
import 'package:school_app/view/screen/Selection%20page.dart';
import 'package:school_app/view/screen/SplashScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // لازم قبل تشغيل التطبيق

  runApp(BlocProvider(create: (_) => AuthCubit(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Color(0xFFF5F5F5)),
      initialRoute: '/', // يبدأ من شاشة البداية
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/selection': (context) => Selectionpage(),
        '/signintc': (context) => Signintc(),
        '/signuptc': (context) =>  Signuptc(),
        '/homeTeacher': (context) => Teacherhomepage(),
        '/homeStudent': (context) => Studenthomepage(),
        '/signinst': (context) => Singinst(),
        '/signupst': (context) => singupst(),
      },
    );
  }
}
