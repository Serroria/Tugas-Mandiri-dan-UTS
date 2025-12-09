// File: lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Callback Example',
      // <<< BARU: Ganti tema warna utama
      theme: ThemeData(
        primarySwatch: Colors.deepOrange, 
      ),
      home: const CallbackExample(), // Halaman utama
      debugShowCheckedModeBanner: false,
    );
  }
}

// <<< BARU: Diubah jadi StatefulWidget agar punya "memori"
class CallbackExample extends StatefulWidget {
  const CallbackExample({super.key});

  @override
  State<CallbackExample> createState() => _CallbackExampleState();
}

// <<< BARU: Ini adalah State ("memori") dari widget kita
class _CallbackExampleState extends State<CallbackExample> {
  
  // <<< BARU: State untuk "mengingat" gambar mana yang sedang aktif
  // Pastikan nama file ini SAMA PERSIS dengan file di folder asset-mu
  String _currentImage = 'assets/images/hamster.png';

  // <<< PINDAH: Fungsi _showMessage dipindah ke dalam State class
  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Action: $message'),
        duration: const Duration(seconds: 1),
      ),
    );
    debugPrint('Action performed: $message');
  }

  // <<< BARU: Fungsi untuk mengubah gambar
  void _changeImage() {
    // 1. Panggil setState() untuk memberitahu Flutter ada perubahan
    setState(() {
      // 2. Logika untuk mengganti gambar
      if (_currentImage == 'assets/images/hamster.png') {
        _currentImage = 'assets/images/hamster2.png';
      } else {
        _currentImage = 'assets/images/hamster.png';
      }
    });

    // 3. Tampilkan juga pesan (dari fungsi yang sudah ada)
    _showMessage(context, 'Gambar diganti!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Callback Example (Stateful)'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // <<< BARU: Widget untuk menampilkan gambar
            Image.asset(
              _currentImage, // Tampilkan gambar berdasarkan "memori"
              height: 150, // Atur tingginya
              width: 150,
            ),
            const SizedBox(height: 30),

            // Tombol ini SEKARANG akan mengganti gambar
            ElevatedButton(
              // <<< BARU: Callback-nya diubah untuk memanggil _changeImage
              onPressed: _changeImage,
              child: const Text('Ganti Gambar!'),
            ),
            const SizedBox(height: 20),

            // Tombol ini TETAP seperti semula (hanya menampilkan pesan)
            InkWell(
              onTap: () {
                // Panggil _showMessage langsung
                _showMessage(context, 'InkWell Tapped!');
              },
              onLongPress: () {
                _showMessage(context, 'InkWell Long Pressed!');
              },
              // <<< BARU: Ganti warna
              splashColor: Colors.deepOrange.withOpacity(0.5),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 12.0),
                decoration: BoxDecoration(
                  // <<< BARU: Ganti warna
                  border: Border.all(color: Colors.deepOrange),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: const Text('Tap or Long Press Me (InkWell)'),
              ),
            )
          ],
        ),
      ),
    );
  }
}