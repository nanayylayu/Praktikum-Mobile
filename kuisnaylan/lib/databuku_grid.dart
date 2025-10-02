import 'package:flutter/material.dart';
import 'buku_data.dart';
import 'databuku_detail.dart';

class DataBukuGridPage extends StatefulWidget {
  const DataBukuGridPage({super.key});

  @override
  State<DataBukuGridPage> createState() => _DataBukuGridPageState();
}

class _DataBukuGridPageState extends State<DataBukuGridPage> {
  final Set<String> savedBooks = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Text("Daftar Buku"),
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
        centerTitle: true,
        elevation: 4,
      ),
      body: ListView.builder( // ✅ Tampilan daftar buku menggunakan ListView
        padding: const EdgeInsets.all(12),
        itemCount: bookList.length,
        itemBuilder: (context, index) {
          final book = bookList[index];
          final isSaved = savedBooks.contains(book.title);

          return GestureDetector(
            onTap: () {
              // ✅ Navigasi ke Halaman Detail Buku
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DataBukuDetailPage(book: book),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ✅ Poster/Gambar buku
                  Hero(
                    tag: book.title,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: 
                      FadeInImage.assetNetwork(
                  placeholder:
                      'images/broken.png', // gambar lokal default (pastikan ada)
                  image: book.imageUrls.isNotEmpty
                      ? book.imageUrls[0]
                      : 'https://via.placeholder.com/150',
                  fit: BoxFit.cover,
                  width: 100,
                  height: 100,
                  imageErrorBuilder: (context, error, stackTrace) {
                    return Image.asset(
                      'images/broken.png',
                      fit: BoxFit.cover,
                      width: 100,
                      height: 100,
                    );
                  },
                ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Teks di kanan
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ✅ Judul buku
                        Text(
                          book.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5C1E8E),
                          ),
                        ),
                        const SizedBox(height: 4),
                        // ✅ Penulis dan Harga
                        Text(
                          "Author: ${book.author} | Price: ${book.price}",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                    ),
                  ),
                  // Tombol favorite
                  IconButton(
                    icon: Icon(
                      isSaved ? Icons.star : Icons.star_border,
                      color: isSaved ? Colors.amber : Colors.grey,
                      size: 28,
                    ),
                    onPressed: () {
                      setState(() {
                        if (isSaved) {
                          savedBooks.remove(book.title);
                        } else {
                          savedBooks.add(book.title);
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}