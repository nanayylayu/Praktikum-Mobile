import 'package:flutter/material.dart';
import 'mobil_data.dart';

class VehicleDetailPage extends StatelessWidget {
  final Vehicle vehicle;
  const VehicleDetailPage({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(vehicle.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(vehicle.imageUrls.first, fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            Text(vehicle.name,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(vehicle.type,
                style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 10),
            // ✅ Menampilkan description
            Text(vehicle.description, style: const TextStyle(fontSize: 16)), 
            const SizedBox(height: 10),
            Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.settings),
                title: Text("Mesin"),
                subtitle: Text(vehicle.engine),
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.local_gas_station),
                title: Text("Bahan Bakar"),
                subtitle: Text(vehicle.fuelType),
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.attach_money),
                title: Text("Harga"),
                subtitle: Text(vehicle.price),
              ),
            ),
            const SizedBox(height: 20),
            const Text("Foto Lainnya:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: vehicle.imageUrls
                    .map((url) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(url, width: 160, fit: BoxFit.cover),
                          ),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text("Kembali"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}