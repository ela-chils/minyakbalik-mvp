import 'package:flutter/material.dart';
import 'transaction_page.dart';

class BuyerPage extends StatelessWidget {
  const BuyerPage({super.key});

  static const Color hijau = Color(0xFF236B3B);
  static const Color krem = Color(0xFFF5F4EC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: krem,
      appBar: AppBar(
        backgroundColor: krem,
        foregroundColor: const Color(0xFF16301F),
        elevation: 0,
        title: const Text(
          'Cari Minyak Jelantah',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kolom pencarian lokasi
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari lokasi atau kecamatan',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Informasi penawaran
            const Text(
              '1 penawaran di sekitar Anda',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF16301F),
              ),
            ),

            const SizedBox(height: 14),

            // Kartu penawaran (klik langsung ke TransactionPage)
            InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TransactionPage(
                      estimatedQty: 5,
                      deliveryMethod: 'jemput',
                      sellerName: 'Siti Nurhaliza',
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFDFE8DA),
                  ),
                ),
                child: Row(
                  children: [
                    // Ikon minyak
                    Container(
                      width: 65,
                      height: 65,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF5E8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.oil_barrel_rounded,
                        size: 38,
                        color: hijau,
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Informasi minyak
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Minyak Jelantah 5 Liter',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Rp25.000',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: hijau,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            '0,8 km · ★ 4,8 · Siti Nurhaliza',
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF4A5E50),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 17,
                      color: hijau,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            // Keterangan harga
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF5E8),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: hijau,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Harga akhir akan disesuaikan dengan berat minyak setelah ditimbang.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF236B3B),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}