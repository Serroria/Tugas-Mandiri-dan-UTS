// File: lib/home_page.dart
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // <<< BARU: Tentukan warna tema agar mudah diganti
    const Color themeColor = Colors.purple;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        backgroundColor: themeColor, // <<< BARU: Ganti warna AppBar
      ),
      body: Center(
        // <<< BARU: Gunakan Column untuk menata gambar dan tombol
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Menengahkan secara vertikal
          children: <Widget>[
            // <<< BARU: Widget untuk menampilkan gambar
            Image.asset(
              'assets/images/hamster.png', // GANTI ini dengan nama file gambarmu
              height: 150, // Atur tinggi gambar
            ),
            const SizedBox(height: 30), // <<< BARU: Jarak antara gambar dan tombol

            // Tombol
            ElevatedButton(
              // <<< BARU: Ganti warna tombol
              style: ElevatedButton.styleFrom(
                backgroundColor: themeColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/second');
              },
              child: const Text(
                'Go to Second Page',
                style: TextStyle(fontSize: 16), // <<< BARU: Besarkan font
              ),
            ),
          ],
        ),
      ),
    );
  }
}