import 'package:flutter/material.dart';
import 'food_menu_data.dart';

class FoodMenuDetailPage extends StatefulWidget {
  final FoodMenu food;
  const FoodMenuDetailPage({super.key, required this.food});

  @override
  State<FoodMenuDetailPage> createState() => _FoodMenuDetailPageState();
}

class _FoodMenuDetailPageState extends State<FoodMenuDetailPage> {
  // State untuk mengontrol warna tombol (agar "tidak statis" - Soal 4)
  Color _buyButtonColor = Colors.orange;

  // Fungsi untuk tombol "Beli" (Soal 4)
  void _buyItem() {
    // Memberikan feedback visual perubahan warna
    setState(() {
      _buyButtonColor = Colors.green; 
    });

    // Menampilkan SnackBar dengan format "berhasil membeli nama_Menu" (Soal 4)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Berhasil membeli ${widget.food.name}"),
        duration: const Duration(seconds: 2),
      ),
    );

    // Kembali ke halaman daftar menu setelah notifikasi
    // Menggunakan Future.delayed agar SnackBar sempat muncul
    Future.delayed(const Duration(milliseconds: 100), () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Menu"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Makanan (Soal 3)
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                widget.food.imageUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 250,
                  color: Colors.grey[200],
                  child: const Center(
                      child: Icon(Icons.broken_image,
                          size: 50, color: Colors.grey)),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Nama, Kategori, Waktu Masak (Soal 3)
            Text(
              widget.food.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  widget.food.category,
                  style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
                ),
                const Text(" | "),
                const Icon(Icons.access_time, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  widget.food.cookingTime,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Harga (Soal 3)
            Text(
              widget.food.price,
              style: const TextStyle(
                  fontSize: 24,
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const Divider(),

            // Deskripsi (Soal 3)
            const Text("Deskripsi:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 5),
            Text(widget.food.description, style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 15),

            // Bahan-bahan (Soal 3)
            const Text("Bahan-bahan:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 5),
            Text(widget.food.ingredients, style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 40),

            // Tombol "Beli" (Soal 4)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _buyItem,
                style: ElevatedButton.styleFrom(
                    backgroundColor: _buyButtonColor, // Perubahan warna dinamis
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    )),
                child: const Text("Pesan Sekarang", style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(height: 10),

            // Tombol Kembali ke list (Soal 3)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: const BorderSide(color: Colors.grey),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text("Kembali ke Daftar Menu"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}