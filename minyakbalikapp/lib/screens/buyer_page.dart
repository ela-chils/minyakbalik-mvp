
import 'package:flutter/material.dart';


class BuyerPage extends StatefulWidget {
  const BuyerPage({super.key});

  @override
  State<BuyerPage> createState() => _BuyerPageState();
}

class _BuyerPageState extends State<BuyerPage> {
  static const Color hijau = Color(0xFF236B3B);
  static const Color krem = Color(0xFFF5F4EC);

  String kataKunci = '';
  String filterDipilih = 'Default';


final List<Map<String, dynamic>> daftarPenawaran = [
  {
    'produk': 'Minyak Jelantah 5 Liter',
    'harga': 25000,
    'jumlah': '5 Liter',
    'jarak': 0.8,
    'rating': 4.8,
    'penjual': 'Siti Nurhaliza',
  },
  {
    'produk': 'Minyak Jelantah 3 Liter',
    'harga': 18000,
    'jumlah': '3 Liter',
    'jarak': 0.5,
    'rating': 4.7,
    'penjual': 'Andi Saputra',
  },
  {
    'produk': 'Minyak Jelantah 8 Liter',
    'harga': 40000,
    'jumlah': '8 Liter',
    'jarak': 1.2,
    'rating': 4.9,
    'penjual': 'Dewi Lestari',
  },
  {
    'produk': 'Minyak Jelantah 4 Liter',
    'harga': 22000,
    'jumlah': '4 Liter',
    'jarak': 0.3,
    'rating': 4.6,
    'penjual': 'Rina Amelia',
  },
  {
    'produk': 'Minyak Jelantah 10 Liter',
    'harga': 50000,
    'jumlah': '10 Liter',
    'jarak': 1.5,
    'rating': 4.9,
    'penjual': 'Budi Santoso',
  },
];


  @override
  Widget build(BuildContext context) {
    
final penawaranTampil = daftarPenawaran.where((item) {
  final informasi = '${item['produk']} ${item['penjual']}';
  return informasi.toLowerCase().contains(kataKunci.toLowerCase());
}).toList();

// Mengurutkan penawaran berdasarkan pilihan filter
if (filterDipilih == 'Harga termurah') {
  penawaranTampil.sort(
    (a, b) => a['harga'].compareTo(b['harga']),
  );
} else if (filterDipilih == 'Harga tertinggi') {
  penawaranTampil.sort(
    (a, b) => b['harga'].compareTo(a['harga']),
  );
} else if (filterDipilih == 'Jarak terdekat') {
  penawaranTampil.sort(
    (a, b) => a['jarak'].compareTo(b['jarak']),
  );
}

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
            TextField(
              onChanged: (value) {
                setState(() {
                  kataKunci = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Cari nama produk atau penjual',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: kataKunci.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          setState(() {
                            kataKunci = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 18),

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text(
      'Urutkan berdasarkan',
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Color(0xFF16301F),
      ),
    ),
    DropdownButton<String>(
      value: filterDipilih,
      underline: const SizedBox(),
      items: const [
        DropdownMenuItem(
          value: 'Default',
          child: Text('Default'),
        ),
        DropdownMenuItem(
          value: 'Harga termurah',
          child: Text('Harga termurah'),
        ),
        DropdownMenuItem(
          value: 'Harga tertinggi',
          child: Text('Harga tertinggi'),
        ),
        DropdownMenuItem(
          value: 'Jarak terdekat',
          child: Text('Jarak terdekat'),
        ),
      ],
      onChanged: (value) {
        setState(() {
          filterDipilih = value!;
        });
      },
    ),
  ],
),

            const SizedBox(height: 10),

            Text(
            '${penawaranTampil.length} penawaran ditemukan',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF16301F),
              ),
            ),
            const SizedBox(height: 14),

            
          if (penawaranTampil.isNotEmpty)
            ...penawaranTampil.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BuyerDetailPage(
                          penawaran: item,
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
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['produk'],
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Rp${item['harga']}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: hijau,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                '${item['jarak']} km · ★ ${item['rating']} · ${item['penjual']}',
                                style: const TextStyle(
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
              );
            }).toList()
          else
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 35),
              child: Center(
                child: Text(
                  'Maaf, penawaran tidak tersedia.',
                  style: TextStyle(
                    color: Color(0xFF4A5E50),
                  ),
                ),
              ),
            ),


            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF5E8),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: hijau),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Harga akhir akan disesuaikan dengan berat minyak setelah ditimbang.',
                      style: TextStyle(
                        fontSize: 12,
                        color: hijau,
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

class BuyerDetailPage extends StatefulWidget {
  final Map<String, dynamic> penawaran;

  const BuyerDetailPage({
    super.key,
    required this.penawaran,
  });

  @override
  State<BuyerDetailPage> createState() => _BuyerDetailPageState();
}

class _BuyerDetailPageState extends State<BuyerDetailPage> {
  String metodePengambilan = 'Dijemput';

  static const Color hijau = Color(0xFF236B3B);

  @override
  Widget build(BuildContext context) {
    final item = widget.penawaran;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4EC),
      appBar: AppBar(
        title: const Text('Detail Penawaran'),
        backgroundColor: const Color(0xFFF5F4EC),
        foregroundColor: const Color(0xFF16301F),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF5E8),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.oil_barrel_rounded,
                    size: 85,
                    color: hijau,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item['produk'],
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF16301F),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Kualitas minyak siap ditimbang',
                    style: TextStyle(
                      color: Color(0xFF4A5E50),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Informasi Penawaran',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            detailItem('Nama Penjual', item['penjual']),
            detailItem('Jumlah Minyak', item['jumlah']),
            detailItem('Harga Penawaran', 'Rp${item['harga']}'),
            detailItem('Jarak Lokasi', '${item['jarak']} km'),
            detailItem('Rating Penjual', '★ ${item['rating']}'),
            const Text(
              'Metode Pengambilan',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            RadioListTile<String>(
              value: 'Dijemput',
              groupValue: metodePengambilan,
              activeColor: hijau,
              title: const Text('Saya mengambil sendiri'),
              subtitle: const Text(
                'Pembeli datang ke lokasi penjual',
              ),
              onChanged: (value) {
                setState(() {
                  metodePengambilan = value!;
                });
              },
            ),
            RadioListTile<String>(
              value: 'Diantar',
              groupValue: metodePengambilan,
              activeColor: hijau,
              title: const Text('Diantar penjual'),
              subtitle: const Text(
                'Penjual mengantarkan minyak kepada pembeli',
              ),
              onChanged: (value) {
                setState(() {
                  metodePengambilan = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BuyerOrderPage(
                        metodePengambilan: metodePengambilan,
                        penawaran: item,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: hijau,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Pesan Sekarang',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailItem(String judul, String isi) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            judul,
            style: const TextStyle(
              color: Color(0xFF4A5E50),
            ),
          ),
          Text(
            isi,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF16301F),
            ),
          ),
        ],
      ),
    );
  }
}


class BuyerOrderPage extends StatelessWidget {
  final String metodePengambilan;
  final Map<String, dynamic> penawaran;

  const BuyerOrderPage({
    super.key,
    required this.metodePengambilan,
    required this.penawaran,
  });

  static const Color hijau = Color(0xFF236B3B);

  @override
  Widget build(BuildContext context) {
    final item = penawaran;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4EC),
      appBar: AppBar(
        title: const Text('Konfirmasi Pesanan'),
        backgroundColor: const Color(0xFFF5F4EC),
        foregroundColor: const Color(0xFF16301F),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.check_circle_rounded,
                color: hijau,
                size: 85,
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'Pesanan Berhasil Dibuat!',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF16301F),
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Pesananmu sedang menunggu konfirmasi penjual.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF4A5E50),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Ringkasan Pesanan',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFDFE8DA),
                ),
              ),
              child: Column(
                children: [
                  orderItem('Produk', item['produk']),
                  orderItem('Penjual', item['penjual']),
                  orderItem('Jumlah', item['jumlah']),
                  orderItem('Harga', 'Rp${item['harga']}'),
                  const Divider(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Sementara',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                      'Rp${item['harga']}',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: hijau,
                      ),
                    ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF5E8),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(Icons.access_time_rounded, color: hijau),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Menunggu konfirmasi penjual. '
                      'Harga akhir akan disesuaikan setelah penimbangan.',
                      style: TextStyle(
                        fontSize: 12,
                        color: hijau,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final navigator = Navigator.of(context);
                  navigator.pop();
                  navigator.pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: hijau,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Kembali ke Daftar Minyak',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget orderItem(String judul, String isi) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            judul,
            style: const TextStyle(
              color: Color(0xFF4A5E50),
            ),
          ),
          Text(
            isi,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF16301F),
            ),
          ),
        ],
      ),
    );
  }
}

