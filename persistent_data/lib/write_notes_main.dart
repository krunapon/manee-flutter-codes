import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  String _note = '';
  final List<String> _notes = [];

  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    debugPrint("path is $path");
    return File('$path/notes.txt');
  }

  Future<String> _readNotes() async {
    try {
      final file = await _localFile;

      // Read the file
      final notes = await file.readAsString();

      return notes;
    } catch (e) {
      // If encountering an error, return ""
      return "";
    }
  }

  Future<void> _saveNotes() async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final File file = File('${appDocDir.path}/notes.txt');
    await file.writeAsString(_notes.join('\n'));
  }

  @override
  void initState() {
    super.initState();
    _readNotes();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Notes App'),
        ),
        body: Column(
          children: [
            TextField(
              style: const TextStyle(fontSize: 20),
              decoration: const InputDecoration(
                hintText: 'Enter your note',
              ),
              onChanged: (text) => _note = text,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _notes.add(_note);
                  _note = '';
                  _saveNotes();
                });
              },
              child: const Text('Save Note',
                  style: TextStyle(fontWeight: FontWeight.w200, fontSize: 20)),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_notes[index],
                        style:
                            const TextStyle(fontSize: 20, color: Colors.blue)),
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
