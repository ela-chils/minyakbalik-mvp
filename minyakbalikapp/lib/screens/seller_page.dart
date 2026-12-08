
import 'package:flutter/material.dart';

class SellerPage extends StatefulWidget {
  const SellerPage({super.key});

  @override
  State<SellerPage> createState() => _SellerPageState();
}

class _SellerPageState extends State<SellerPage> {
  static const Color hijau = Color(0xFF236B3B);
  static const Color krem = Color(0xFFF5F4EC);

  final TextEditingController produkController =
      TextEditingController();
  final TextEditingController jumlahController =
      TextEditingController();
  final TextEditingController hargaController =
      TextEditingController();
  final TextEditingController lokasiController =
      TextEditingController();

  String metodePengambilan = 'Dijemput pembeli';

  final List<Map<String, dynamic>> daftarPenawaran = [];

  @override
  void dispose() {
    produkController.dispose();
    jumlahController.dispose();
    hargaController.dispose();
    lokasiController.dispose();
    super.dispose();
  }

  void tambahPenawaran() {
    if (produkController.text.isEmpty ||
        jumlahController.text.isEmpty ||
        hargaController.text.isEmpty ||
        lokasiController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lengkapi semua data penawaran terlebih dahulu.'),
        ),
      );
      return;
    }

    final harga = int.tryParse(hargaController.text);
    final jumlah = double.tryParse(jumlahController.text);

    if (harga == null || harga <= 0 ||
        jumlah == null || jumlah <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Jumlah liter dan harga harus berupa angka positif.'),
        ),
      );
      return;
    }

    setState(() {
      daftarPenawaran.add({
        'produk': produkController.text,
        'jumlah': jumlah,
        'harga': harga,
        'lokasi': lokasiController.text,
        'metode': metodePengambilan,
      });
    });

    produkController.clear();
    jumlahController.clear();
    hargaController.clear();
    lokasiController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Penawaran berhasil ditambahkan!'),
      ),
    );
  }

  
void editPenawaran(int index) {
  final item = daftarPenawaran[index];

  final editProduk = TextEditingController(text: item['produk']);
  final editJumlah = TextEditingController(
    text: item['jumlah'].toString(),
  );
  final editHarga = TextEditingController(
    text: item['harga'].toString(),
  );
  final editLokasi = TextEditingController(text: item['lokasi']);

  String editMetode = item['metode'];

  showDialog(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Edit Penawaran'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: editProduk,
                    decoration: const InputDecoration(
                      labelText: 'Nama Produk',
                    ),
                  ),
                  TextField(
                    controller: editJumlah,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Jumlah (Liter)',
                    ),
                  ),
                  TextField(
                    controller: editHarga,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Harga (Rupiah)',
                    ),
                  ),
                  TextField(
                    controller: editLokasi,
                    decoration: const InputDecoration(
                      labelText: 'Lokasi',
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: editMetode,
                    decoration: const InputDecoration(
                      labelText: 'Metode Pengambilan',
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Dijemput pembeli',
                        child: Text('Dijemput pembeli'),
                      ),
                      DropdownMenuItem(
                        value: 'Diantar penjual',
                        child: Text('Diantar penjual'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() {
                          editMetode = value;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Batal'),
              ),
              ElevatedButton(
                onPressed: () {
                  final harga = int.tryParse(editHarga.text);
                  final jumlah = double.tryParse(editJumlah.text);

                  if (editProduk.text.trim().isEmpty ||
                      editLokasi.text.trim().isEmpty ||
                      harga == null || harga <= 0 ||
                      jumlah == null || jumlah <= 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Periksa kembali data penawaran.'),
                      ),
                    );
                    return;
                  }

                  setState(() {
                    daftarPenawaran[index] = {
                      'produk': editProduk.text.trim(),
                      'jumlah': jumlah,
                      'harga': harga,
                      'lokasi': editLokasi.text.trim(),
                      'metode': editMetode,
                    };
                  });

                  Navigator.pop(dialogContext);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Penawaran berhasil diperbarui!'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: hijau,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Simpan'),
              ),
            ],
          );
        },
      );
    },
  ).then((_) {
    editProduk.dispose();
    editJumlah.dispose();
    editHarga.dispose();
    editLokasi.dispose();
  });
}


  String formatRupiah(int harga) {
    return 'Rp${harga.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    )}';
  }

  Widget fieldInput({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF16301F),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFFDFE8DA),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFFDFE8DA),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: krem,
      appBar: AppBar(
        backgroundColor: krem,
        foregroundColor: const Color(0xFF16301F),
        elevation: 0,
        title: const Text(
          'Dashboard Penjual',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: hijau,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Kelola Penawaranmu!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Jual minyak jelantah dan bantu kurangi limbah.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    '${daftarPenawaran.length} Penawaran Dibuat',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Tambah Penawaran',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF16301F),
              ),
            ),
            const SizedBox(height: 16),

            fieldInput(
              label: 'Nama Produk',
              hint: 'Contoh: Minyak Jelantah',
              controller: produkController,
            ),
            const SizedBox(height: 14),

            fieldInput(
              label: 'Jumlah Minyak (Liter)',
              hint: 'Contoh: 5',
              controller: jumlahController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            const SizedBox(height: 14),

            fieldInput(
              label: 'Harga (Rupiah)',
              hint: 'Contoh: 25000',
              controller: hargaController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),

            fieldInput(
              label: 'Lokasi Penjual',
              hint: 'Masukkan lokasi penjemputan',
              controller: lokasiController,
            ),

            const SizedBox(height: 18),

            const Text(
              'Metode Pengambilan',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF16301F),
              ),
            ),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFDFE8DA)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: metodePengambilan,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: 'Dijemput pembeli',
                      child: Text('Dijemput pembeli'),
                    ),
                    DropdownMenuItem(
                      value: 'Diantar penjual',
                      child: Text('Diantar penjual'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        metodePengambilan = value;
                      });
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: tambahPenawaran,
                icon: const Icon(Icons.add),
                label: const Text(
                  'Publikasikan Penawaran',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: hijau,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Penawaran Saya',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF16301F),
              ),
            ),
            const SizedBox(height: 12),

            if (daftarPenawaran.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 42,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Belum ada penawaran.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

            ...daftarPenawaran.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['produk'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('${item['jumlah']} Liter'),
                      Text(formatRupiah(item['harga'])),
                      Text('Lokasi: ${item['lokasi']}'),
                      Text('Pengambilan: ${item['metode']}'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton.icon(
                            onPressed: () {
                              editPenawaran(index);
                            },
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Edit'),
                            style: TextButton.styleFrom(
                              foregroundColor: hijau,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                daftarPenawaran.removeAt(index);
                              });
                            },
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            tooltip: 'Hapus penawaran',
                          ),
                        ],
                      ),

                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
