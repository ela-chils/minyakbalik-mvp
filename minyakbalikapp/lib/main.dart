import 'package:flutter/material.dart';
import 'screens/seller_page.dart';
import 'screens/buyer_page.dart';

void main() {
  runApp(const MinyakBalikApp());
}

class MinyakBalikApp extends StatelessWidget {
  const MinyakBalikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MinyakBalik',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF5F4EC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF236B3B),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color hijau = Color(0xFF236B3B);
  static const Color krem = Color(0xFFF5F4EC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 30),

                // Logo aplikasi
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF5E8),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.recycling_rounded,
                    size: 65,
                    color: hijau,
                  ),
                ),

                const SizedBox(height: 22),

                // Nama aplikasi
                const Text(
                  'MinyakBalik',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: hijau,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Kumpulkan. Transaksikan. Daur Ulang.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF4A5E50),
                  ),
                ),

                const SizedBox(height: 45),

                const Text(
                  'Selamat Datang!',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF16301F),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Pilih peranmu untuk mulai menggunakan MinyakBalik.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF4A5E50),
                  ),
                ),

                const SizedBox(height: 30),

                // Tombol Penjual
                RoleButton(
                  icon: Icons.storefront_rounded,
                  title: 'Masuk sebagai Penjual',
                  description: 'Jual minyak jelantah yang kamu miliki',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SellerPage(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 16),

                // Tombol Pembeli
                RoleButton(
                  icon: Icons.shopping_bag_rounded,
                  title: 'Masuk sebagai Pembeli',
                  description: 'Temukan dan beli minyak jelantah',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BuyerPage(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 40),

                const Text(
                  'Bersama menjaga lingkungan dari limbah minyak.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF4A5E50),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget tombol pilihan peran
class RoleButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onPressed;

  const RoleButton({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF236B3B),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 20,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: Row(
          children: [
            Icon(icon, size: 32),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 17),
          ],
        ),
      ),
    );
  }
}
