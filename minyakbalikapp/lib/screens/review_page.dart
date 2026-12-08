import 'package:flutter/material.dart';

class ReviewPage extends StatefulWidget {
  final String sellerName;
  final double actualWeight;
  final String totalFormatted;
  final String paymentMethod;

  const ReviewPage({
    super.key,
    this.sellerName = 'Siti Nurhaliza',
    this.actualWeight = 5,
    this.totalFormatted = 'Rp25.000',
    this.paymentMethod = 'GoPay',
  });

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  static const Color hijau = Color(0xFF236B3B);
  static const Color hijauMuda = Color(0xFFEAF5E8);
  static const Color krem = Color(0xFFF5F4EC);
  static const Color teksGelap = Color(0xFF16301F);
  static const Color teksMut = Color(0xFF4A5E50);
  static const Color garis = Color(0xFFDFE8DA);
  static const Color bintang = Color(0xFF9A6700);

  int _rating = 0;
  bool _submitted = false;
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  String _fm(double n) {
    final s = n == n.roundToDouble() ? n.toInt().toString() : n.toString();
    return s.replaceAll('.', ',');
  }

  void _submitReview() {
    if (_rating <= 0 || _submitted) return;
    setState(() {
      _submitted = true;
    });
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
          'Ulasan Penjual',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: _submitted ? _buildSubmittedView() : _buildFormView(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormView() {
    return Column(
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
              Text(
                'Transaksi dengan ${widget.sellerName}',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: teksGelap,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_fm(widget.actualWeight)} L · ${widget.totalFormatted} via ${widget.paymentMethod}',
                style: const TextStyle(fontSize: 12, color: teksMut),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: garis),
          ),
          child: Column(
            children: [
              const Text(
                'Bagaimana pengalaman transaksi Anda?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: teksGelap,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _rating == 0
                    ? 'Pilih bintang 1 sampai 5'
                    : 'Rating dipilih: $_rating dari 5 bintang',
                style: const TextStyle(fontSize: 12, color: teksMut),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 1; i <= 5; i++)
                    SizedBox(
                      width: 46,
                      height: 46,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () => setState(() => _rating = i),
                        icon: Icon(
                          Icons.star_rounded,
                          size: 34,
                          color: _rating >= i ? bintang : garis,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _noteController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Tulis catatan untuk penjual (opsional)',
                  hintStyle: const TextStyle(fontSize: 12, color: teksMut),
                  filled: true,
                  fillColor: krem,
                  contentPadding: const EdgeInsets.all(12),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: garis, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: hijau, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 50,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _rating > 0 ? _submitReview : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: hijau,
              foregroundColor: Colors.white,
              disabledBackgroundColor: hijau.withValues(alpha: 0.45),
              disabledForegroundColor: Colors.white.withValues(alpha: 0.75),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Kirim Ulasan',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmittedView() {
    final note = _noteController.text.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Column(
          children: [
            Container(
              width: 60,
              height: 60,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: hijau,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 32,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Ulasan terkirim',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: teksGelap,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Terima kasih telah menilai ${widget.sellerName}.',
              style: const TextStyle(fontSize: 12, color: teksMut),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: hijauMuda,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: garis),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Rating: ★ $_rating/5',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: bintang,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                note.isEmpty ? 'Catatan: Tidak ada catatan tambahan.' : 'Catatan: "$note"',
                style: const TextStyle(fontSize: 13, color: teksMut),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 50,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
            style: ElevatedButton.styleFrom(
              backgroundColor: hijau,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Kembali ke Beranda',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
        ),
      ],
    );
  }
}