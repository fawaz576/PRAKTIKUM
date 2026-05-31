import 'package:flutter/material.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  // Fungsi untuk memunculkan AlertDialog "Konfirmasi Pinjam"
  void _showConfirmationDialog(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Column(
            children: [
              Icon(Icons.bookmark, color: Color(0xFF34495E), size: 30),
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
              onPressed: () => Navigator.pop(dialogContext, false),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.grey),
                minimumSize: const Size(100, 40),
              ),
              child: const Text('Batal', style: TextStyle(color: Colors.black)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF34495E),
                minimumSize: const Size(100, 40),
              ),
              child: const Text('Ok', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
    if ((ok ?? false) && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Buku berhasil dipinjam!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F8F5), // Background kehijauan soft
      body: SafeArea(
        child: Row(
          children: [
            // ================= Kiri: Menu Kategori =================
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    // Banner Utama Ruang Baca Digital
                    Container(
                      height: 110,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/gambar2.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.black.withValues(alpha: 0.4),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Ruang Baca Digital:',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14),
                            ),
                            Text(
                              'Pinjam & Baca Buku secara Gratis',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Tombol-Tombol Kategori
                    _buildCategoryButton('Fiksi & Novel', isActive: true),
                    _buildCategoryButton('Teknologi & IT'),
                    _buildCategoryButton('Sains & Matematika'),
                    _buildCategoryButton('Sejarah Dunia'),
                  ],
                ),
              ),
            ),

            // Vertical Divider Tipis
            Container(width: 1, color: Colors.grey.withValues(alpha: 0.3)),

            // ================= Kanan: Detail Buku =================
            Expanded(
              flex: 6,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Grid/Row Preview Gambar Buku mini di atas
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildBookThumbnail('assets/images/gambar2.png'),
                        _buildBookThumbnail('assets/images/gambar2.png'),
                        _buildBookThumbnail('assets/images/gambar2.png'),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Informasi Detail Buku
                    const Text(
                      'Hujan',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      'Tere Liye',
                      style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Novel ini menceritakan tentang persahabatan, cinta, dan perpisahan yang berlatar masa depan setelah bencana besar.',
                      style: TextStyle(
                          fontSize: 11, color: Colors.black87, height: 1.4),
                    ),
                    const SizedBox(height: 12),
                    // Atribut Jumlah Halaman & Bahasa
                    Row(
                      children: [
                        _buildAttributeBadge('320 Hal'),
                        const SizedBox(width: 8),
                        _buildAttributeBadge('Bahasa Indo'),
                      ],
                    ),
                    const Spacer(),
                    // Tombol Pinjam Buku
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: () => _showConfirmationDialog(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(
                              0xFF34495E), // Warna abu-abu gelap biru tua
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'Pinjam Buku',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Helper: Membuat Tombol Kategori
  Widget _buildCategoryButton(String title, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      width: double.infinity,
      height: 40,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white.withValues(alpha: 0.8),
          side: BorderSide(
              color: isActive ? Colors.teal : Colors.grey.shade400,
              width: isActive ? 1.5 : 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: TextStyle(
                color: Colors.black87,
                fontSize: 12,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal),
          ),
        ),
      ),
    );
  }

  // Widget Helper: Membuat Preview Gambar Buku Mini
  Widget _buildBookThumbnail(String imagePath) {
    return Container(
      width: 50,
      height: 75,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.white, width: 2),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 4,
              offset: const Offset(0, 2)),
        ],
      ),
    );
  }

  // Widget Helper: Membuat Badge Info Atribut Buku
  Widget _buildAttributeBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFAED6F1).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
            fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blueGrey),
      ),
    );
  }
}
