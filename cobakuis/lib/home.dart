import 'package:flutter/material.dart';
import 'food_list.dart'; // Halaman daftar makanan
import 'login.dart'; // Halaman login untuk logout

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Menampilkan username user yang login (Soal 2)
            Text(
              "Selamat datang, $username!",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            // Tombol ke Halaman Daftar Makanan
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FoodListPage()),
                );
              },
              child: const Text("Lihat Daftar Makanan"),
            ),
            const SizedBox(height: 10),
            // Tombol Logout (Kembali ke LoginPage dan hapus riwayat)
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                  (route) => false, // Menghapus semua rute sebelumnya
                );
              },
              child: const Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}