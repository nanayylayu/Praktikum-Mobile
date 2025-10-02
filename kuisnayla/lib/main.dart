import 'package:flutter/material.dart';
import 'login.dart'; // Import halaman login sebagai home screen awal

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kuis Pemrograman Aplikasi Mobile',
      debugShowCheckedModeBanner: false, // Menghilangkan banner 'Debug'
      theme: ThemeData(
        primarySwatch: Colors.orange, // Mengganti warna utama menjadi Orange
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      // Aplikasi dimulai dari Halaman Login
      home: LoginPage(),
    );
  }
}