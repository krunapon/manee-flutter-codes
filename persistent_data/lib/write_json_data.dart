import 'dart:convert';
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
  String _key = '';
  String _value = '';
  Map<String, String> _entries = {};

  Future<void> _loadEntries() async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    final File file = File('${appDocDir.path}/data.json');
    if (await file.exists()) {
      final stringData = await file.readAsString();
      final mapData = jsonDecode(stringData) as Map<String, String>;
      _entries = mapData;
    }
  }

  Future<void> _saveEntries() async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final File file = File('${appDocDir.path}/data.json');
    final jsonEncoded = jsonEncode(_entries);
    await file.writeAsString(jsonEncoded);
  }

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
            appBar: AppBar(
              title: const Text('Key-Value App',
                  style: TextStyle(fontSize: 30, color: Colors.blue)),
            ),
            body: Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  TextField(
                    style: const TextStyle(fontSize: 20),
                    decoration: const InputDecoration(hintText: 'Enter key'),
                    onChanged: (text) => _key = text,
                  ),
                  TextField(
                    style: const TextStyle(fontSize: 20),
                    decoration: const InputDecoration(hintText: 'Enter value'),
                    onChanged: (text) => _value = text,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _entries[_key] = _value;
                        _key = '';
                        _value = '';
                        _saveEntries();
                      });
                    },
                    child:
                        const Text('Add Entry', style: TextStyle(fontSize: 20)),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _entries.length,
                      itemBuilder: (context, index) {
                        final key = _entries.keys.toList()[index];
                        final value = _entries[key];
                        return ListTile(
                          title: Text('$key: $value',
                              style: const TextStyle(fontSize: 20)),
                        );
                      },
                    ),
                  )
                ]))));
  }
}
