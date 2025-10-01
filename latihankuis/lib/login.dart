import 'package:flutter/material.dart';
import 'home.dart'; // ✅ Pastikan ini ada dan mengimport HomePage yang benar

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userC = TextEditingController();
  final passC = TextEditingController();

  // ignore: unused_element
  void _login() {
    if (userC.text.isNotEmpty && passC.text.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          // Memanggil HomePage dari home.dart yang berisi tombol
          builder: (_) => HomePage(username: userC.text),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Isi username & password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // ... (Sisa kode build LoginPage tetap sama)
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 320, 
          child: Card(
            // ...
              child: Column(
                // ... (Elemen-elemen login)
              ),
            ),
          ),
        ),
      );
  }
}

