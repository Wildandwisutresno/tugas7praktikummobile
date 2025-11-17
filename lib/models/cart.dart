import 'package:flutter/material.dart';
import 'package:pertemuan7/models/product.dart';

class Cart extends ChangeNotifier{
  final List<Product> _items = [];
  List<Product> get items => _items;
  int get totalItems => _items.length;

  void add (Product product){
    _items.add(product);
    notifyListeners();
  }

void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  // 🗑 Hapus berdasarkan data produk (opsional)
  void removeProduct(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  // 🚮 Hapus semua
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

}