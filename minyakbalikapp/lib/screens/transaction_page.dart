import 'package:flutter/material.dart';

class TransactionPage extends StatefulWidget {
  final int estimatedQty;
  final String deliveryMethod; // 'jemput' | 'antar'
  final String sellerName;
  final int pricePerLiter;

  const TransactionPage({
    super.key,
    required this.estimatedQty,
    required this.deliveryMethod,
    this.sellerName = 'Siti Nurhaliza',
    this.pricePerLiter = 5000,
  });

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  static const Color hijau = Color(0xFF236B3B);
  static const Color hijauMuda = Color(0xFFEAF5E8);
  static const Color krem = Color(0xFFF5F4EC);
  static const Color teksGelap = Color(0xFF16301F);
  static const Color teksMut = Color(0xFF4A5E50);
  static const Color garis = Color(0xFFDFE8DA);

  late double _actualWeight;
  late final TextEditingController _weightController;

  @override
  void initState() {
    super.initState();
    _actualWeight = widget.estimatedQty.toDouble();
    _weightController = TextEditingController(text: _fm(_actualWeight));
  }

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  double get _total => _actualWeight * widget.pricePerLiter;

  bool get _weightValid => _actualWeight > 0 && _actualWeight <= 50;

  String _rp(num n) {
    final rounded = n.round().abs().toString();
    final buf = StringBuffer();
    for (int i = 0; i < rounded.length; i++) {
      if (i > 0 && (rounded.length - i) % 3 == 0) buf.write('.');
      buf.write(rounded[i]);
    }
    return '${n < 0 ? '-' : ''}Rp$buf';
  }

  String _fm(num n) {
    final raw = n is double && n == n.roundToDouble()
        ? n.toInt().toString()
        : n.toString();
    return raw.replaceAll('.', ',');
  }

  void _onWeightChanged(String value) {
    final parsed = double.tryParse(value.replaceAll(',', '.'));
    setState(() {
      _actualWeight =
          (parsed == null || parsed.isNaN || parsed < 0) ? 0 : parsed;
    });
  }

  void _submitWeight() {
    if (!_weightValid) return;
    // Nanti dihubungkan ke Step 2 (Menunggu Penjual)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Hasil timbang ${_fm(_actualWeight)} L (${_rp(_total)}) siap dikirim.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: krem,
      appBar: AppBar(
        backgroundColor: krem,
        foregroundColor: teksGelap,
        elevation: 0,
        title: const Text(
          'Timbang Minyak',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: hijauMuda,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: garis),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Pesanan dibuat',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: teksGelap,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Metode: ${widget.deliveryMethod == 'jemput' ? 'Dijemput ke lokasi penjual' : 'Diantar ke titik koleksi'}. Timbang minyak di lokasi, lalu masukkan berat aktual.',
                          style: const TextStyle(fontSize: 12, color: teksMut),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: garis),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Berat aktual (Liter)',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: teksMut,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _weightController,
                          textAlign: TextAlign.center,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: teksGelap,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide:
                                  const BorderSide(color: garis, width: 1.5),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide:
                                  const BorderSide(color: hijau, width: 1.5),
                            ),
                          ),
                          onChanged: _onWeightChanged,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Perkiraan ${_fm(widget.estimatedQty)} L',
                              style:
                                  const TextStyle(fontSize: 12, color: teksMut),
                            ),
                            Text(
                              _rp(_total),
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: hijau,
                              ),
                            ),
                          ],
                        ),
                        if (!_weightValid) ...[
                          const SizedBox(height: 6),
                          const Text(
                            'Masukkan berat antara 0,1 hingga 50 Liter.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFFB3261E),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _weightValid ? _submitWeight : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: hijau,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: hijau.withValues(alpha: 0.45),
                        disabledForegroundColor:
                            Colors.white.withValues(alpha: 0.75),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Kirim Hasil Timbang',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}