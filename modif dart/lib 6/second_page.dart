// File: lib/second_page.dart
import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    // <<< BARU: Tentukan warna tema agar konsisten dengan HomePage
    const Color themeColor = Colors.purple;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Second Page'),
        backgroundColor: themeColor, // <<< BARU: Ganti warna AppBar
        // Tombol 'back' akan muncul otomatis di sini
      ),
      body: Center(
        // <<< DIPERBAIKI: Gunakan Column sebagai SATU-SATUNYA child dari Center
        child: Column(
          // <<< DIPERBAIKI: Properti ini harus di luar children
          mainAxisAlignment: MainAxisAlignment.center,
          
          // <<< DIPERBAIKI: Widget harus ada di dalam list 'children'
          children: <Widget>[
            // Widget gambar
            Image.asset(
              'assets/images/hamster2.png', // Pastikan gambar ini ada di assets/images/
              height: 150,
            ),
            // Jarak
            const SizedBox(height: 30),
            
            // Tombol
            ElevatedButton(
              // <<< BARU: Ganti warna tombol agar serasi
              style: ElevatedButton.styleFrom(
                backgroundColor: themeColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              onPressed: () {
                Navigator.pop(context); // Callback untuk kembali
              },
              child: const Text(
                'Go Back',
                style: TextStyle(fontSize: 16), // <<< BARU: Besarkan font
              ),
            ),
          ],
        ),
      ),
    );
  }
}