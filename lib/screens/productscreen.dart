import 'package:flutter/material.dart';
import 'package:pertemuan7/models/cart.dart';
import 'package:pertemuan7/models/product.dart';
import 'package:pertemuan7/screens/cartscreen.dart';
import 'package:provider/provider.dart';

class Productscreen extends StatelessWidget {
  const Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar produk
    final items = <Product>[
      Product("Adaptor"),
      Product("Baju"),
      Product("Celana"),
      Product("Sepatu"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Produk Tersedia"),
        centerTitle: true,
        actions: [
          Consumer<Cart>(
            builder: (_, cart, __) {
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.shopping_cart_outlined),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const Cartscreen()),
                        );
                      },
                    ),

                    // Badge custom
                    if (cart.totalItems > 0)
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red,
                        ),
                        child: Text(
                          cart.totalItems.toString(),
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          )
        ],
      ),

      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) =>
            const Divider(height: 1, thickness: .4),
        itemBuilder: (context, index) {
          final data = items[index];

          return ListTile(
            title: Text(
              data.nama,
              style: const TextStyle(fontSize: 16),
            ),
            trailing: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
              ),
              onPressed: () {
                context.read<Cart>().add(data);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${data.nama} ditambahkan"),
                    duration: const Duration(milliseconds: 900),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text("Tambah"),
            ),
          );
        },
      ),
    );
  }
}
