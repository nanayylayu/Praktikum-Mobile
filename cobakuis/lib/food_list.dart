import 'package:flutter/material.dart';
import 'food_data.dart';
import 'food_detail.dart';

class FoodListPage extends StatelessWidget {
  const FoodListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Makanan")),
      // Menggunakan ListView.builder untuk menampilkan daftar data
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: foodList.length,
        itemBuilder: (context, index) {
          final food = foodList[index];
          return GestureDetector(
            onTap: () {
              // Navigasi ke Detail Page saat item diklik (Soal 2)
              Navigator.push(context, MaterialPageRoute(builder: (_) => FoodDetailPage(food: food)));
            },
            child: Card(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Menampilkan Gambar dari URL (Soal 2)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        food.image,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 100,
                          height: 100,
                          color: Colors.grey[200],
                          child: const Icon(Icons.broken_image, color: Colors.grey),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nama Makanan (Soal 2)
                          Text(food.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), 
                          const SizedBox(height: 4),
                          // Kategori (Soal 2)
                          Text("Kategori: ${food.category}", style: TextStyle(color: Colors.grey[700])),
                          const SizedBox(height: 4),
                          // Harga (Soal 2)
                          Text("Rp ${food.price.toStringAsFixed(0)}", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 8),
                          // Tombol Pesan (Opsional, mengarahkan ke detail)
                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => FoodDetailPage(food: food)));
                              },
                              child: const Text("Pesan"),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}