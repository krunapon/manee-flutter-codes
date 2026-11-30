import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:persistent_data/models/student.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  late List<Student> students;

  @override
  void initState() {
    super.initState();
    // Initialize with sample data
    loadStudents();
  }

  void loadStudents() {
    // Simulating JSON data from an API or file
    const String jsonData = '''
    [
      {
        "name": "John Doe",
        "age": 20,
        "grade": "A",
        "courses": ["Mobile Dev", "Web Dev"]
      },
      {
        "name": "Jane Smith",
        "age": 21,
        "grade": "B+",
        "courses": ["Database", "AI"]
      }
    ]
    ''';

    // Parse JSON string to List<dynamic>
    final List<dynamic> parsedJson = jsonDecode(jsonData);

    // Convert each JSON object to Student
    students = parsedJson.map((json) => Student.fromJson(json)).toList();
  }

  void _addNewStudent() {
    // Example of creating a new Student and converting to JSON
    final newStudent = Student(
      name: "New Student",
      age: 19,
      grade: "B",
      courses: ["Flutter", "Dart"],
    );

    // Convert to JSON (could be sent to an API)
    final json = newStudent.toJson();
    debugPrint('New student as JSON: $json');

    setState(() {
      students.add(newStudent);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management', style: TextStyle(fontSize: 30)),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              title: Text(
                student.name,
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Age: ${student.age}',
                    style: const TextStyle(fontSize: 20),
                  ),
                  Text(
                    'Grade: ${student.grade}',
                    style: const TextStyle(fontSize: 20),
                  ),
                  Text(
                    'Courses: ${student.courses.join(", ")}',
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewStudent,
        child: const Icon(Icons.add),
      ),
    );
  }
}
