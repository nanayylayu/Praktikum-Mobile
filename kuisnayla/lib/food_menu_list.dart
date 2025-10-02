import 'package:flutter/material.dart';
import 'food_menu_data.dart';
import 'food_menu_detail.dart';

class FoodMenuListPage extends StatelessWidget {
  const FoodMenuListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Food Menu")),
      // Menampilkan daftar menu (Soal 2)
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: foodMenuList.length,
        itemBuilder: (context, index) {
          final food = foodMenuList[index];
          return GestureDetector(
            onTap: () {
              // Navigasi ke Detail Page saat item diklik (Soal 3)
              Navigator.push(context, MaterialPageRoute(builder: (_) => FoodMenuDetailPage(food: food)));
            },
            child: Card(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Poster/Gambar Menu (Soal 2)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        food.imageUrl,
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
                          // Judul Menu (Soal 2)
                          Text(
                            food.name, 
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ), 
                          const SizedBox(height: 4),
                          // Kategori (Soal 2)
                          Text(
                            food.category, 
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                          const SizedBox(height: 4),
                          // Harga (Soal 2)
                          Text(
                            food.price, 
                            style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    // Ikon panah untuk navigasi
                    const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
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