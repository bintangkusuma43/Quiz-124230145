// lib/main.dart (Modifikasi)

import 'package:flutter/material.dart';
// Ganti impor home_page.dart menjadi login_page.dart
import 'pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Game Store App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        primaryColor: Colors.deepPurple,
        useMaterial3: true,
      ),
      // ✅ Ubah halaman awal (home) menjadi LoginPage
      home: const LoginPage(),
    );
  }
}
