import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Studenthomepage extends StatelessWidget {
  const Studenthomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6, // عدد التبويبات
      child: Scaffold(
        appBar: AppBar(
          title: const Center(
            child: Text(
              'الصفحة الرئيسية',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          backgroundColor: const Color(0xFF8BB82C),
          bottom: TabBar(
            isScrollable: true,
            tabs: [
              for (int grade = 1; grade <= 6; grade++)
                Tab(
                  child: Text(
                    'الصف $grade ابتدائي',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),

        // القائمة الجانبية
        endDrawer: Drawer(
          child: Container(
            color: const Color(0xFF2A3F85),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: const BoxDecoration(color: Color(0xFF2A3F85)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClipOval(
                        child: Image.asset(
                          'images/logo.png',
                          height: 80,
                          width: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'مدرستي',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                // عناصر القائمة
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Column(
                    children: [
                      const ListTile(
                        leading: Icon(Icons.home, color: Colors.white),
                        title: Text(
                          'الرئيسية',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      const ListTile(
                        leading: Icon(Icons.settings, color: Colors.white),
                        title: Text(
                          'الإعدادات',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      const ListTile(
                        leading: Icon(
                          Icons.table_rows_rounded,
                          color: Colors.white,
                        ),
                        title: Text(
                          'الجدول',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      const ListTile(
                        leading: Icon(
                          Icons.notifications_active,
                          color: Colors.white,
                        ),
                        title: Text(
                          'الإبلاغات',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      const ListTile(
                        leading: Icon(
                          Icons.grading_outlined,
                          color: Colors.white,
                        ),
                        title: Text(
                          'الدرجات',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      ListTile(
                        leading: Icon(Icons.logout, color: Colors.white),
                        title: Text(
                          'تسجيل الخروج',
                          style: TextStyle(color: Colors.white),
                        ),
                        onTap: () async {
                          await FirebaseAuth.instance.signOut();
                          Navigator.pushReplacementNamed(context, '/selection');
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // التبويبات
        body: TabBarView(
          children: [
            for (int grade = 1; grade <= 6; grade++)
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'لا توجد دروس ',
                    style: TextStyle(
                      fontSize: 24,
                      color: Color.fromARGB(255, 189, 12, 59),
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
