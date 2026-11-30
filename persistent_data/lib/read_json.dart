import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JSON Reader Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CourseDataScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CourseDataScreen extends StatefulWidget {
  const CourseDataScreen({super.key});

  @override
  State<CourseDataScreen> createState() => _CourseDataScreenState();
}

class _CourseDataScreenState extends State<CourseDataScreen> {
  String courseName = '';
  String instructorName = '';
  String instructorRoom = '';
  List<Map<String, dynamic>> students = [];
  bool isLoading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadCourseData();
  }

  Future<void> loadCourseData() async {
    try {
      // Read JSON file
      String jsonString = await rootBundle.loadString('files/data.json');

      // Parse JSON string to Map
      Map<String, dynamic> jsonData = jsonDecode(jsonString);

      setState(() {
        // Extract course data
        courseName = jsonData['course']['name'];
        instructorName = jsonData['course']['instructor']['name'];
        instructorRoom = jsonData['course']['instructor']['room'];

        // Extract students data
        students = List<Map<String, dynamic>>.from(jsonData['students']);

        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = 'Error loading JSON data: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Information'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(
                  child: Text(error, style: const TextStyle(color: Colors.red)))
              : Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Course: $courseName',
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Instructor: $instructorName',
                        style: const TextStyle(fontSize: 18),
                      ),
                      Text(
                        'Room: $instructorRoom',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Students:',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: ListView.builder(
                          itemCount: students.length,
                          itemBuilder: (context, index) {
                            final student = students[index];
                            return Card(
                              child: ListTile(
                                leading: const Icon(Icons.person),
                                title: Text(student['name']),
                                subtitle: Text('ID: ${student['id']}'),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}
