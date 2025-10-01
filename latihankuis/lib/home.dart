import 'package:flutter/material.dart';
import 'mobil_grid.dart';
import 'login.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatelessWidget {
  // ✅ Menerima data username
  final String username;
  const HomePage({super.key, required this.username});

  Future<void> _launchGoogle() async {
    final url = Uri.parse("https://www.google.com");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw Exception('Tidak dapat meluncurkan URL: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ✅ Menampilkan data username
            Text(
              "Selamat datang, $username!",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const VehicleGridPage()),
                );
              },
              child: const Text("Lihat Mobil"),
            ),
            // ✅ Tombol Logout
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false, // Menghapus semua route sebelumnya
                );
              },
              child: const Text("Logout"),
            ),
            ElevatedButton(
              onPressed: _launchGoogle,
              child: const Text("Coba Launch"),
            ),
          ],
        ),
      ),
    );
  }
}