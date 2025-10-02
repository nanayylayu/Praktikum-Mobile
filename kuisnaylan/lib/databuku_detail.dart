import 'package:flutter/material.dart';
import 'buku_data.dart';
import 'package:url_launcher/url_launcher.dart';

class DataBukuDetailPage extends StatefulWidget {
  final Book book;
  const DataBukuDetailPage({super.key, required this.book});

  @override
  State<DataBukuDetailPage> createState() => _DataBukuDetailPageState();
}

class _DataBukuDetailPageState extends State<DataBukuDetailPage> {
  int quantity = 1; // Diubah agar awalannya 1, menunjukkan pembelian pertama

  // Fungsi untuk meluncurkan URL (Soal 3)
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // ignore: only_throw_errors
      throw Exception('Could not launch $url');
    }
  }

  // Fungsi utilitas untuk membersihkan harga string menjadi integer
  int parsePrice(String price) {
    String cleaned = price.replaceAll("Rp", "").replaceAll(".", "").trim();
    return int.tryParse(cleaned) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    int priceInt = parsePrice(book.price);
    int totalPrice = priceInt * quantity;

    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: Text(book.title),
        centerTitle: true,
        // ✅ Tombol kembali (navigasi mudah kembali ke Daftar Buku)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF7E57C2), Color(0xFFB388FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Hero Image
            Hero(
              tag: book.title,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: FadeInImage.assetNetwork(
                  placeholder: 'images/broken.png',
                  image: book.imageUrls.isNotEmpty
                      ? book.imageUrls[2]
                      : 'https://via.placeholder.com/150',
                  fit: BoxFit.cover,
                  width: 300,
                  height: 400,
                  imageErrorBuilder: (context, error, stackTrace) {
                    return Image.asset(
                      'images/broken.png',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 400,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Nama + kategori
            Center(
              child: Column(
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5C1E8E),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    book.author,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Info Card (Menampilkan informasi buku lengkap)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 5,
              shadowColor: Colors.deepPurple.withOpacity(0.3),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildInfoRow(Icons.people, "Author", book.author),
                    const Divider(),
                    _buildInfoRow(Icons.money, "Price", book.price),
                    const Divider(),
                    _buildInfoRow(
                      Icons.bookmark,
                      "Description",
                      book.description,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // ✅ Tombol untuk membuka halaman link buku (url_launcher)
            ElevatedButton.icon(
              onPressed: () => _launchUrl(book.officialUrl),
              icon: const Icon(Icons.link),
              label: const Text("Buka Link Resmi"),
            ),
            const SizedBox(height: 20),

            // Jumlah Pesanan & Harga Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Jumlah Pesanan: $quantity",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Total: Rp $totalPrice",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // ✅ Tombol "Beli Sekarang" (Soal 4)
            Center(
              child: ElevatedButton(
                // ✅ Tombol berubah warna (tidak statis) saat ditekan/hover
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.resolveWith<Color>((
                    Set<MaterialState> states,
                  ) {
                    if (states.contains(MaterialState.pressed)) {
                      return const Color.fromARGB(
                        255,
                        186,
                        109,
                        206,
                      ); // warna saat tombol ditekan
                    } else if (states.contains(MaterialState.hovered)) {
                      return const Color.fromARGB(
                        255,
                        109,
                        27,
                        105,
                      ); // warna saat hover
                    }
                    return const Color.fromARGB(
                      255,
                      77,
                      16,
                      120,
                    ); // warna normal
                  }),
                  padding: MaterialStateProperty.all(
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
                  ),
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),

                onPressed: () {
                  setState(() {
                    quantity++; // Increment jumlah pesanan untuk simulasi
                  });

                  // ✅ Memunculkan snackbar bertuliskan "berhasil membeli nama_buku"
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Berhasil beli ${book.title} x $quantity\nTotal: Rp ${priceInt * quantity}",
                        style: const TextStyle(fontSize: 16),
                      ),
                      backgroundColor: Colors.deepPurple,
                      duration: const Duration(seconds: 2),
                    ),
                  );

                  // ✅ Kembali ke halaman daftar buku setelah 1 detik
                  Future.delayed(const Duration(seconds: 1), () {
                    Navigator.pop(context);
                  });
                },

                child: const Text(
                  "Beli Sekarang",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pembantu untuk baris informasi
  Widget _buildInfoRow(IconData icon, String label, dynamic value) {
    String displayValue;
    if (value is List) {
      displayValue = value.join(", ");
    } else {
      displayValue = value.toString();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple, size: 22),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              displayValue,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}