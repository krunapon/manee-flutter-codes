import 'package:flutter/material.dart';
import 'package:persistent_data/screens/student_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student JSON Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StudentListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
