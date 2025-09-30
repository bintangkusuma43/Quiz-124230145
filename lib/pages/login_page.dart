// lib/pages/login_page.dart

import 'package:flutter/material.dart';
import 'home_page.dart';

// Ubah menjadi StatefulWidget agar bisa mengelola state input (username & password)
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller untuk mengambil nilai dari TextField
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // State untuk menampilkan pesan error
  String? _errorMessage;

  // Konstanta untuk kredensial yang valid
  static const String validUsername = 'bintang';
  static const String validPassword = '145';

  // Fungsi untuk menangani proses login
  void _handleLogin() {
    final String username = _usernameController.text;
    final String password = _passwordController.text;

    // Logika Pengecekan Kredensial
    if (username == validUsername && password == validPassword) {
      // Login Sukses
      setState(() {
        _errorMessage = null; // Hapus pesan error jika ada
      });

      // Navigasi ke HomePage (menggunakan pushReplacement untuk mencegah kembali ke halaman login)
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else {
      // Login Gagal
      setState(() {
        _errorMessage = 'Username atau password salah. Coba: bintang / 145';
      });
    }
  }

  @override
  void dispose() {
    // Bersihkan controller saat widget dihapus
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Animal Information Login',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 30),

              const Text(
                'Selamat Datang!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 40),

              // Input Username
              TextField(
                controller: _usernameController, // Menghubungkan controller
                decoration: const InputDecoration(
                  labelText: 'Username (bintang)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 20),

              // Input Password
              TextField(
                controller: _passwordController, // Menghubungkan controller
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password (145)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 20),

              // Pesan Error (jika ada)
              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: Text(
                    _errorMessage!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

              // Tombol Login
              ElevatedButton(
                onPressed: _handleLogin, // Panggil fungsi login
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'LOGIN',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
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
