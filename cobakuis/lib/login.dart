import 'package:flutter/material.dart';
import 'home.dart'; // Import halaman tujuan setelah login

class LoginPage extends StatefulWidget {
  // Widget Stateful karena memiliki input yang dikontrol oleh TextEditingController
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userC = TextEditingController();
  final passC = TextEditingController();
  
  // GANTI DATA: Sesuaikan '015' dengan 3 digit terakhir NIM Anda untuk validasi (Soal 1)
  static const String correctPassword = '015'; 

  void _login() {
    if (userC.text.isEmpty || passC.text.isEmpty) {
      // Menampilkan SnackBar jika input kosong
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Isi username & password")));
    } else if (passC.text == correctPassword) { 
      // Navigasi ke Halaman Home jika password benar
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomePage(username: userC.text), // Meneruskan username
        ),
      );
    } else {
      // Menampilkan SnackBar jika password salah
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Password salah")));
    }
  }

  @override
  void dispose() {
    // Membersihkan controller setelah widget tidak digunakan
    userC.dispose();
    passC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Welcome back to MiniLens!", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 30),
            // Input Username
            TextField(
              controller: userC, 
              decoration: const InputDecoration(labelText: "Username", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            // Input Password (obscureText: true untuk menyembunyikan)
            TextField(
              controller: passC, 
              decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()), 
              obscureText: true,
            ),
            const SizedBox(height: 20),
            // Tombol Login
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _login, 
                child: const Text("Login", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}