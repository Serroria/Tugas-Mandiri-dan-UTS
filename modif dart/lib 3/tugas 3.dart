// File: lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const LoginApp());
}

class LoginApp extends StatelessWidget {
  const LoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App',
      theme: ThemeData(
        // <<< BARU: Ganti tema warna
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// <<< BARU: Diubah menjadi StatefulWidget
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

// <<< BARU: Ini adalah State class yang berpasangan
class _LoginPageState extends State<LoginPage> {
  // --- State Variables ---
  // 1. Controller untuk mengambil teks
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // 2. State untuk show/hide password
  bool _isPasswordObscure = true;
  // -----------------------

  // <<< BARU: Fungsi untuk menampilkan pop-up
  void _showLoginPopup() {
    // Ambil teks dari controller
    final String username = _usernameController.text;
    final String password = _passwordController.text;

    // Tampilkan dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Login Info'),
          // Tampilkan teks yang diinput
          content: Text('Username: $username\nPassword: $password'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Tutup pop-up
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // <<< BARU: Fungsi untuk toggle show/hide password
  void _togglePasswordVisibility() {
    // Gunakan setState untuk "memberitahu" Flutter agar me-render ulang
    setState(() {
      _isPasswordObscure = !_isPasswordObscure; // Balik nilainya
    });
  }

  // <<< BARU: Jangan lupa dispose controller untuk hemat memori
  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page'),
      ),
      // <<< BARU: Gunakan SingleChildScrollView agar bisa di-scroll
      // Ini mencegah error "bottom overflowed" saat keyboard muncul
      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Ganti warna ikon agar sesuai tema
              Icon(Icons.lock_outline,
                  size: 80, color: Theme.of(context).primaryColor),
              const SizedBox(height: 40),

              // Input Username
              TextField(
                controller: _usernameController, // <<< BARU: Hubungkan controller
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Enter your username or email',
                  labelText: 'Username/Email',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Input Password
              TextField(
                controller: _passwordController, // <<< BARU: Hubungkan controller
                obscureText: _isPasswordObscure, // <<< BARU: Gunakan state
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock_open_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  // <<< BARU: Hidupkan ikon show/hide password
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordObscure
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: _togglePasswordVisibility, // Panggil fungsi
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Tombol Login
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                onPressed: _showLoginPopup, // <<< BARU: Panggil fungsi pop-up
                child:
                    const Text('LOGIN', style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  debugPrint('Forgot password tapped');
                },
                child: const Text('Forgot Password?'),
              ),
              const SizedBox(height: 40), // <<< BARU: Beri jarak
              // <<< BARU: Tambahkan namamu
              const Text(
                'Dibuat oleh: MERYLIEN JOVANDA',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}