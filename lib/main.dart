import 'package:flutter/material.dart';
import 'package:pertemuan7/models/cart.dart';
import 'package:pertemuan7/screens/productscreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Cart(),
      child: const MaterialApp(
        title: 'Produk',
        home: Productscreen() ,
        debugShowCheckedModeBanner: false,
      ),
    )
  );
}

