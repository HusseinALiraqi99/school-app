import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:open_file/open_file.dart';
import 'dart:io';

class Teacherhomepage extends StatefulWidget {
  const Teacherhomepage({super.key});

  @override
  State<Teacherhomepage> createState() => _TeacherhomepageState();
}

class _TeacherhomepageState extends State<Teacherhomepage> {
  final Map<int, List<Map<String, String>>> filesPerGrade = {
    1: [],
    2: [],
    3: [],
    4: [],
    5: [],
    6: [],
  };

  Future<void> _pickFile(int grade) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      String fileName = result.files.single.name;
      String filePath = result.files.single.path!;

      setState(() {
        filesPerGrade[grade]!.add({
          'name': fileName,
          'path': filePath, // نخزن المسار المحلي
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'الصفحة الرئيسية',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF8BB82C),
          bottom: TabBar(
            isScrollable: true,
            tabs: [
              for (int grade = 1; grade <= 6; grade++)
                Tab(text: 'الصف $grade ابتدائي'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            for (int grade = 1; grade <= 6; grade++)
              SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () => _pickFile(grade),
                      child: const Text("إضافة ملف"),
                    ),
                    const SizedBox(height: 20),
                    ...filesPerGrade[grade]!.asMap().entries.map(
                      (entry) {
                        int index = entry.key + 1; // تسلسل الملف
                        Map<String, String> file = entry.value;

                        return Card(
                          child: ListTile(
                            title: Text("$index - ${file['name']}"),
                            trailing: const Icon(Icons.open_in_new),
                            onTap: () async {
                              await OpenFile.open(file['path']); // يفتح الملف من الجهاز
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
