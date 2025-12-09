// File: lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  // PERBAIKAN: Menggunakan super.key (gaya Dart 3+)
  // yang memperbaiki warning 'use_super_parameters'.
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp adalah widget root yang penting
    return MaterialApp(
      title: 'Registrasi Form',
      theme: ThemeData(primarySwatch: Colors.indigo), // Mengatur tema warna
      home: const RegistrasiPage(), // Halaman awal aplikasi
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug
    );
  }
}

// Halaman Registrasi (Stateful karena perlu state form dan loading)
class RegistrasiPage extends StatefulWidget {
  // PERBAIKAN: Menggunakan super.key (gaya Dart 3+)
  const RegistrasiPage({super.key});

  // PERBAIKAN: Menambahkan ignore untuk warning 'library_private_types_in_public_api'
  // Ini adalah pola standar StatefulWidget, jadi aman untuk diabaikan.
  // ignore: library_private_types_in_public_api
  @override
  _RegistrasiPageState createState() => _RegistrasiPageState();
}

class _RegistrasiPageState extends State<RegistrasiPage> {
  // 1. GlobalKey untuk mengidentifikasi dan mengelola state Form
  final _formKey = GlobalKey<FormState>();
  // State untuk melacak status loading
  bool _isLoading = false;

  // 2. Controller untuk setiap TextFormField
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _konfirmasiPasswordController = TextEditingController();

  // 3. Penting: Dispose controller saat widget dihancurkan
  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _konfirmasiPasswordController.dispose();
    super.dispose();
  }

  // 4. Fungsi untuk menangani logika submit
  void _submitRegistrasi() {
    // 5. Validasi form menggunakan GlobalKey
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) {
      // Jika form tidak valid, tampilkan pesan error dan hentikan proses
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Harap perbaiki error pada form.'),
            backgroundColor: Colors.red),
      );
      return;
    }

    // Jika form valid, lanjutkan proses
    setState(() {
      _isLoading = true; // Tampilkan loading indicator
    });

    // Ambil data dari controller
    final nama = _namaController.text;
    final email = _emailController.text;
    final password = _passwordController.text;

    debugPrint('Data Registrasi (Valid):');
    debugPrint('Nama: $nama');
    debugPrint('Email: $email');
    debugPrint('Password: $password');

    // 6. Simulasi proses network/API call (Operasi Asynchronous)
    Future.delayed(const Duration(seconds: 3), () {
      // 7. PERBAIKAN (dari prompt sebelumnya): Cek 'mounted'
      if (!mounted) return;

      setState(() {
        _isLoading = false; // Sembunyikan loading
      });

      // Tampilkan pesan sukses
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Registrasi Berhasil!'),
            backgroundColor: Colors.green),
      );

      // Opsional: Reset form setelah sukses
      _formKey.currentState?.reset();
      _namaController.clear();
      _emailController.clear();
      _passwordController.clear();
      _konfirmasiPasswordController.clear();
    });
  }

  // 8. Bangun UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Registrasi"),
      ),
      // 9. Gunakan SingleChildScrollView agar form bisa di-scroll
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          // 10. Widget Form yang terhubung dengan GlobalKey
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // <<< BARU: Menambahkan gambar di sini >>>
                Image.asset(
                  // GANTI ini dengan nama file gambarmu
                  'assets/images/hamster.png', 
                  height: 120, // Atur tinggi gambar sesuai kebutuhan
                ),
                // <<< BARU: Menambahkan jarak antara gambar dan form >>>
                const SizedBox(height: 24),
                // 11. Gunakan TextFormField dengan validator
                TextFormField(
                  controller: _namaController,
                  // Menggunakan 'const' karena semua argumennya konstan
                  decoration: const InputDecoration(
                      labelText: "Nama Lengkap",
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama tidak boleh kosong';
                    }
                    if (value.length < 3) {
                      return 'Nama minimal 3 karakter';
                    }
                    return null; // Valid
                  },
                ),

                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                      labelText: "Email",
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder()),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email tidak boleh kosong';
                    }
                    if (!value.contains('@') || !value.contains('.')) {
                      return 'Format email tidak valid';
                    }
                    return null; // Valid
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                      labelText: "Password",
                      prefixIcon: Icon(Icons.lock), // Ikon gembok biasa
                      border: OutlineInputBorder()),
                  obscureText: true, // Sembunyikan input password
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password tidak boleh kosong';
                    }
                    if (value.length < 6) {
                      return 'Password minimal 6 karakter';
                    }
                    return null; // Valid
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _konfirmasiPasswordController,
                  // PERBAIKAN: Mengganti 'Icons.lock_check' (tidak ada) 
                  // dengan 'Icons.lock_outline' (ikon yang valid).
                  decoration: const InputDecoration(
                      labelText: "Konfirmasi Password",
                      prefixIcon: Icon(Icons.lock_outline), // Ikon gembok outline
                      border: OutlineInputBorder()),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Konfirmasi password tidak boleh kosong';
                    }
                    if (value != _passwordController.text) {
                      return 'Konfirmasi password tidak cocok';
                    }
                    return null; // Valid
                  },
                ),
                const SizedBox(height: 32),
                // 12. Tampilkan loading atau tombol
                _isLoading
                    ? const Center(
                        child: CircularProgressIndicator()) // Tampilkan loading
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            padding:
                                const EdgeInsets.symmetric(vertical: 16)),
                        onPressed: _submitRegistrasi, // Panggil fungsi submit
                        child: const Text('REGISTRASI',
                            style: TextStyle(fontSize: 16)),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}