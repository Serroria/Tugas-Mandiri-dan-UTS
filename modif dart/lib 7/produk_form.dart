// File: lib/produk_form.dart
import 'package:flutter/material.dart';
import 'produk_detail.dart'; // Import halaman detail

class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key}) : super(key: key);
  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _hargaController.dispose();
    super.dispose();
  }

  void _kirimData() {
    String kode = _kodeController.text;
    String nama = _namaController.text;
    int harga = int.tryParse(_hargaController.text) ?? 0;

    if (kode.isNotEmpty && nama.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProdukDetail(
            kodeProduk: kode,
            namaProduk: nama,
            harga: harga,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Kode dan Nama tidak boleh kosong!'),
            backgroundColor: Colors.orange),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // <<< BARU: Tentukan warna tema agar serasi
    const Color themeColor = Colors.indigo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Data Produk'),
        backgroundColor: themeColor, // <<< MODIFIKASI: Ganti warna AppBar
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // <<< BARU: Tambahkan gambar di sini
              Image.asset(
                'assets/images/hamster.png', // Pastikan path ini benar
                height: 120, // Atur tinggi
              ),
              const SizedBox(height: 24), // <<< BARU: Jarak

              // <<< MODIFIKASI: Tambahkan style ke TextField
              TextField(
                controller: _kodeController,
                decoration: const InputDecoration(
                  labelText: "Kode Produk",
                  prefixIcon: Icon(Icons.qr_code), // <<< BARU: Ikon
                  border: OutlineInputBorder(), // <<< BARU: Bingkai
                ),
              ),
              const SizedBox(height: 16),
              // <<< MODIFIKASI: Tambahkan style ke TextField
              TextField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: "Nama Produk",
                  prefixIcon: Icon(Icons.shopping_bag), // <<< BARU: Ikon
                  border: OutlineInputBorder(), // <<< BARU: Bingkai
                ),
              ),
              const SizedBox(height: 16),
              // <<< MODIFIKASI: Tambahkan style ke TextField
              TextField(
                controller: _hargaController,
                decoration: const InputDecoration(
                  labelText: "Harga",
                  prefixIcon: Icon(Icons.attach_money), // <<< BARU: Ikon
                  border: OutlineInputBorder(), // <<< BARU: Bingkai
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                // <<< MODIFIKASI: Ganti warna tombol
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: _kirimData, // Panggil fungsi _kirimData
                child: const Text(
                  'Lihat Detail',
                  style: TextStyle(fontSize: 16),
                ),
              ),

              // <<< BARU: Tambahkan namamu di bawah
              const SizedBox(height: 32), // Jarak
              const Center(
                child: Text(
                  'Dibuat oleh: Merylien Jovanda',
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}