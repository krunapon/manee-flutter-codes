import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Handler Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ImageHandlerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ImageHandlerScreen extends StatefulWidget {
  const ImageHandlerScreen({super.key});

  @override
  State<ImageHandlerScreen> createState() => _ImageHandlerScreenState();
}

class _ImageHandlerScreenState extends State<ImageHandlerScreen> {
  File? _selectedImage;
  String? _savedImagePath;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });

        // Save the image
        final Directory appDir = await getApplicationDocumentsDirectory();
        final String savedImagePath = '${appDir.path}/saved_image.jpg';

        // Copy the image file to app directory
        await _selectedImage!.copy(savedImagePath);

        setState(() {
          _savedImagePath = savedImagePath;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Image saved successfully!')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image: $e')),
      );
    }
  }

  Future<void> _loadSavedImage() async {
    try {
      if (_savedImagePath != null) {
        setState(() {
          _selectedImage = File(_savedImagePath!);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Image loaded successfully!')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No saved image found!')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading image: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Handler Demo'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image display area
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _selectedImage != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          _selectedImage!,
                          fit: BoxFit.contain,
                        ),
                      )
                    : const Icon(
                        Icons.image,
                        size: 100,
                        color: Colors.grey,
                      ),
              ),
              const SizedBox(height: 20),
              // Upload button
              ElevatedButton(
                onPressed: _pickImage,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 45),
                ),
                child: const Text('Upload Image'),
              ),
              const SizedBox(height: 10),
              // Load button
              ElevatedButton(
                onPressed: _savedImagePath != null ? _loadSavedImage : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 45),
                ),
                child: const Text('Load Saved Image'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
