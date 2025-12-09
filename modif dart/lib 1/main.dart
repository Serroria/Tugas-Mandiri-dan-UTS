// File: lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Di sini kita bisa set tema utama, tapi kita akan ubah di halaman saja
    return const MaterialApp(
      title: 'SetState Example',
      home: CounterPage(), // Halaman utama adalah CounterPage
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug
    );
  }
}

// StatefulWidget untuk halaman counter
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  _CounterPageState createState() => _CounterPageState();
}

// State class yang berasosiasi dengan CounterPage
class _CounterPageState extends State<CounterPage> {
  int _counter = 0; // Variabel state untuk menyimpan nilai counter

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // 4. Bangun UI yang menggunakan state
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ALAT BUAT NGITUNG'),
        backgroundColor: Colors.teal, // <<< BARU: Mengganti warna AppBar
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // --- GAMBAR DITAMBAHKAN DI SINI ---
            Image.asset(
              'assets/images/hamster.png', // <<< BARU: Ganti ini dengan nama file gambarmu
              height: 150, // <<< BARU: Atur tinggi gambar (opsional)
            ),
            const SizedBox(height: 20),
            const Text(
              'You have pushed the button this many times how much the hamster will eat a almond:',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.teal, // <<< BARU: Mengganti warna angka counter
                  ),
            ),
            const SizedBox(height: 20), // <<< BARU: Menambah jarak
            const Text(
              'Dibuat oleh: MERYLIEN JOVANDA', // <<< BARU: Menambahkan namamu
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        backgroundColor: Colors.teal, // <<< BARU: Mengganti warna FloatingActionButton
        child: const Icon(Icons.add),
      ),
    );
  }
}