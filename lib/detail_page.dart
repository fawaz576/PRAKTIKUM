import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  // Dialog Pop-up Konfirmasi Pinjam Buku
  void _showConfirmationDialog(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Column(
            children: [
              Icon(Icons.bookmark, color: Color(0xFF34495E), size: 35),
              SizedBox(height: 8),
              Text(
                'Konfirmasi Pinjam',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ],
          ),
          content: const Text(
            'Apakah Anda yakin ingin meminjam buku ini?\nBatas waktu 7 Hari.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.grey),
                minimumSize: const Size(100, 40),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text('Batal', style: TextStyle(color: Colors.black)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF34495E),
                minimumSize: const Size(100, 40),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text('Ok', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
    if ((ok ?? false) && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Buku Berhasil Dipinjam!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F8F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8F8F5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Preview Gambar Buku Berjejer di bagian atas
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildBookThumbnail(),
                        const SizedBox(width: 12),
                        _buildBookThumbnail(),
                        const SizedBox(width: 12),
                        _buildBookThumbnail(),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // Informasi Judul & Penulis
                    const Text(
                      'Hujan',
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                    const Text(
                      'Tere Liye',
                      style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 12),

                    // Deskripsi Buku
                    const Text(
                      'Novel ini menceritakan tentang persahabatan, cinta, dan perpisahan yang berlatar masa depan setelah bencana alam besar melanda bumi.',
                      style: TextStyle(
                          fontSize: 13, color: Colors.black87, height: 1.5),
                    ),
                    const SizedBox(height: 16),

                    // Badge Indikator Atribut
                    Row(
                      children: [
                        _buildAttributeBadge('320 Hal'),
                        const SizedBox(width: 10),
                        _buildAttributeBadge('Bahasa Indo'),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Tombol Utama Pinjam Buku diletakkan paling bawah layar
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => _showConfirmationDialog(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF34495E), // Warna gelap biru keabuan
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Pinjam Buku',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Helper: Thumbnail Gambar Buku
  Widget _buildBookThumbnail() {
    return Container(
      width: 65,
      height: 95,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white, width: 2),
        image: const DecorationImage(
          image: AssetImage('assets/images/gambar2.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }

  // Widget Helper: Badge Info Atribut
  Widget _buildAttributeBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFAED6F1).withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2C3E50)),
      ),
    );
  }
}
