import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MyHomePage());
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  Future<void> writeJson() async {
    try {
      // Get directory
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/data.json');

      // Create simple JSON data
      Map<String, dynamic> data = {"name": "John", "age": 25};

      // Write to file
      String jsonString = jsonEncode(data);
      await file.writeAsString(jsonString);
      print('File written to: ${file.path}');

      // Verify by reading
      String contents = await file.readAsString();
      print('File contents: $contents');
    } catch (e) {
      print('Error writing file: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('JSON Writer')),
      body: Center(
        child: ElevatedButton(
          onPressed: writeJson,
          child: const Text('Write JSON to File'),
        ),
      ),
    );
  }
}
