import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Потрібно для MethodChannel
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Native + Camera Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const platform = MethodChannel('com.example.lab/native_variant1');

  String _nativeMessage = 'Тут буде відповідь від нативного коду';
  File? _image;
  final ImagePicker _picker = ImagePicker();

  // Функція для виклику нативного коду (Варіант 1)
  Future<void> _getNativeData() async {
    String result;
    try {
      final String data = await platform.invokeMethod('getStaticString');
      result = 'Відповідь платформи: $data';
    } on PlatformException catch (e) {
      result = "Не вдалося отримати дані: '${e.message}'.";
    }

    setState(() {
      _nativeMessage = result;
    });
  }

  // Функція для отримання фото з камери
  Future<void> _takePhoto() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);

    if (photo != null) {
      setState(() {
        _image = File(photo.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Варіант 1: Native + Camera Demo'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // --- БЛОК 1: MethodChannel ---
              const Text(
                'Результат MethodChannel:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  _nativeMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.blueAccent),
                ),
              ),
              ElevatedButton(
                onPressed: _getNativeData,
                child: const Text('Отримати str з нативу'),
              ),
              const Divider(height: 50, thickness: 2),

              // --- БЛОК 2: Камера ---
              const Text(
                'Фото з камери:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _image == null
                  ? Container(
                height: 200,
                width: 200,
                color: Colors.grey[300],
                child: const Icon(Icons.image, size: 50, color: Colors.grey),
              )
                  : Image.file(
                _image!,
                height: 300,
              ),
              const SizedBox(height: 20),
              FloatingActionButton(
                onPressed: _takePhoto,
                tooltip: 'Зробити фото',
                child: const Icon(Icons.camera_alt),
              ),
            ],
          ),
        ),
      ),
    );
  }
}