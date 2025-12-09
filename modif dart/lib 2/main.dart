// File: lib/main.dart
// <<< DIPERBAIKI: Import ini salah dan tidak diperlukan.
// import 'dart:nativewrappers/_internal/vm/lib/ffi_patch.dart'; 

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'User Input Example',
      home: UserInputPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class UserInputPage extends StatefulWidget {
  const UserInputPage({super.key});

  @override
  _UserInputPageState createState() => _UserInputPageState();
}

class _UserInputPageState extends State<UserInputPage> {
  String _inputText = "";
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //definisi warna
    // <<< DIPERBAIKI: Harus 'Colors' (dengan 's'), bukan 'Color'
    const Color themeColor = Colors.indigo; 
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Input Example'),
        backgroundColor: themeColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              'assets/images/hamster.png', 
              height: 150, 
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              onChanged: (value) {
                setState(() {
                  _inputText = value;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Enter some text',
                hintText: 'Type here...',
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: themeColor, width: 2.0),
                  // Kamu menambahkan ini, bagus!
                  borderRadius: BorderRadius.all(Radius.circular(10.0)), 
                ),
                floatingLabelStyle: TextStyle(color: themeColor), // <<< Saya tambahkan ini dari kode saya sebelumnya
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'You entered: $_inputText',
              style: const TextStyle(
                  fontSize: 18,
                  color: themeColor,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: themeColor,
              ),
              onPressed: () {
                _controller.clear();
                setState(() {
                  _inputText = "";
                });
              },
              child: const Text('Clear Text'),
            ),
            const SizedBox(height: 30), 
            // <<< DIPERBAIKI: Ada kesalahan syntax (tutup kurung) di bawah ini
            const Text(
              'Dibuat oleh: MERYLIEN JOVANDA',
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ), // <<< DIPERBAIKI: Kurung ')' untuk TextStyle
            ), // <<< DIPERBAIKI: Kurung ')' untuk Text
          ], // <<< DIPERBAIKI: Kurung ']' untuk list children
        ),
      ),
    );
  }
}