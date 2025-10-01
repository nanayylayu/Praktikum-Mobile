import 'package:flutter/material.dart';
import 'food_data.dart';
import 'package:url_launcher/url_launcher.dart';

// Halaman Detail menggunakan StatefulWidget untuk mengelola status jumlah pesanan dan total harga (Soal 4)
class FoodDetailPage extends StatefulWidget {
  final Food food;
  const FoodDetailPage({super.key, required this.food});

  @override
  State<FoodDetailPage> createState() => _FoodDetailPageState();
}

class _FoodDetailPageState extends State<FoodDetailPage> {
  // Controller untuk input jumlah pesanan
  final TextEditingController _quantityController =
      TextEditingController(text: '1');
  int _orderQuantity = 1;
  int _totalPrice = 0;

  @override
  void initState() {
    super.initState();
    _totalPrice = widget.food.price; // Inisialisasi harga total awal
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  // Fungsi untuk menghitung total harga saat tombol Checkout ditekan (Soal 4)
  void _calculateTotal() {
    final int? quantity = int.tryParse(_quantityController.text);
    if (quantity != null && quantity > 0) {
      setState(() {
        _orderQuantity = quantity;
        // Tampilan harga berubah sesuai jumlah menu yang dipesan (Konsep Stateful)
        _totalPrice = widget.food.price * _orderQuantity;
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Total Harga diupdate! Pesanan: $_orderQuantity")));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Jumlah pesanan tidak valid")));
    }
  }

  // Fungsi untuk meluncurkan URL (Soal 3)
  Future<void> _launchUrl(String urlString) async {
    final url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tidak dapat meluncurkan URL: $urlString')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Page"),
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
                widget.food.image,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 200,
                  color: Colors.grey[200],
                  child: const Center(
                      child: Icon(Icons.broken_image,
                          size: 50, color: Colors.grey)),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Nama, Kategori, Kalori (Soal 3)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.food.name,
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold)),
                      Text("Harga: Rp ${widget.food.price.toStringAsFixed(0)}",
                          style: const TextStyle(
                              fontSize: 18,
                              color: Colors.green,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(widget.food.category,
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey)),
                    Text("${widget.food.calories} kalori",
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Deskripsi (Soal 3)
            const Text("Deskripsi:",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(widget.food.description),
            const SizedBox(height: 10),

            // Komposisi/Bahan (Soal 3)
            const Text("Komposisi:",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(widget.food.ingredients.join(', ')),
            const SizedBox(height: 20),

            // Tombol URL Go To / Link Resep (Soal 3)
            ElevatedButton.icon(
              onPressed: () => _launchUrl(widget.food.recipeUrl),
              icon: const Icon(Icons.link),
              label: const Text("url go to (Link Resep)"),
            ),

            const SizedBox(height: 30),
            const Divider(),

            // Input Jumlah Pesanan dan Tampilan Harga Total (Soal 4)
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: _quantityController,
                    keyboardType:
                        TextInputType.number, // Memastikan input hanya angka
                    decoration: const InputDecoration(
                      labelText: "Jumlah Pesanan",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text("Harga Total:",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      // Menampilkan harga total yang dihitung stateful
                      Text("Rp ${_totalPrice.toStringAsFixed(0)}",
                          style: const TextStyle(
                              fontSize: 20,
                              color: Colors.red,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                )
              ],
            ),

            const SizedBox(height: 15),
            // Tombol Checkout (Soal 4)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    _calculateTotal, // Memanggil fungsi perhitungan total
                style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15)),
                child: const Text("Checkout", style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(height: 30),
            // Tombol Kembali ke list (Soal 3)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Kembali ke Daftar Makanan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
