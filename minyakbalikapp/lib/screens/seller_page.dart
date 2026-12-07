
import 'package:flutter/material.dart';

class SellerPage extends StatelessWidget {
  const SellerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Penjual'),
        backgroundColor: const Color(0xFF236B3B),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Selamat datang, Penjual!'),
      ),
    );
  }
}
