import 'package:flutter/material.dart';
import 'package:xii_rpl_3/models/model_quran.dart';

class QuranDetailScreen extends StatelessWidget {
  final modelQuran surah;

  const QuranDetailScreen({Key? key, required this.surah}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('${surah.nama} (${surah.asma})'),
        backgroundColor: Colors.cyan[700],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header Surah
            Text(
              surah.nama,
              style: Theme.of(context).textTheme.headline6?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              surah.asma,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.cyan[800]),
            ),
            const SizedBox(height: 20),

            // Informasi Surat (kotak - tabel center)
            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: [
                  _buildInfoCard('Arti', surah.arti),
                  _buildInfoCard('Jumlah Ayat', '${surah.ayat}'),
                  _buildInfoCard('Jenis Surat', surah.type),
                  _buildInfoCard('Urutan Pewahyuan', '${surah.urut}'),
                  _buildInfoCard('Nomor Surat', '${surah.nomor}'),
                  _buildInfoCard('Jumlah Rukuk', '${surah.rukuk}'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Keterangan dalam bentuk kotak (tabel)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Keterangan:',
                style: Theme.of(context).textTheme.subtitle1?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.cyan[50],
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.cyan.shade100),
              ),
              child: Text(
                surah.keterangan,
                style: const TextStyle(fontSize: 16, height: 1.5),
                textAlign: TextAlign.justify,
              ),
            ),
            const SizedBox(height: 24),

            // Tombol Audio
            ElevatedButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: const Text('Putar Audio'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan[700],
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Audio URL: ${surah.audio}')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Kotak Info (Card)
  Widget _buildInfoCard(String title, String value) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.cyan[50],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.cyan.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 16), textAlign: TextAlign.justify),
        ],
      ),
    );
  }
}
