import 'package:flutter/material.dart';
import 'package:pertemuan7/models/cart.dart';
import 'package:provider/provider.dart';

class Cartscreen extends StatelessWidget {
  const Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Isi Keranjang"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),

      body: Consumer<Cart>(
        builder: (_, cart, __) {

          // tampilan jika kosong
          if (cart.items.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada barang",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: cart.items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final data = cart.items[i];

              return Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    // avatar kotak
                    Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        data.nama[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.indigo,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(width: 14),

                    // nama produk
                    Expanded(
                      child: Text(
                        data.nama,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // tombol hapus beda total
                    TextButton.icon(
                      onPressed: () {
                        cart.removeItem(i);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${data.nama} telah dihapus"),
                            duration: const Duration(milliseconds: 900),
                          ),
                        );
                      },
                      icon: const Icon(Icons.delete, color: Colors.red),
                      label: const Text(
                        "Hapus",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
