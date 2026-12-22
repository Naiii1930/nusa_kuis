
import 'package:flutter/material.dart';

import '../kuis/kuis_screen.dart';

class KategoriScreen extends StatelessWidget {
  const KategoriScreen({super.key});

  final List<Map<String, dynamic>> kategori = const [
    {
      'nama': 'Fakultas',
      'ikon': Icons.school_rounded,
      'warna': Color(0xFF6750E8),
      'deskripsi': 'Kenali fakultas dan program studi',
    },
    {
      'nama': 'Fasilitas',
      'ikon': Icons.apartment_rounded,
      'warna': Color(0xFF00A896),
      'deskripsi': 'Jelajahi fasilitas kampus',
    },
    {
      'nama': 'Sejarah',
      'ikon': Icons.history_edu_rounded,
      'warna': Color(0xFFFF8A34),
      'deskripsi': 'Pelajari sejarah kampus',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6750E8), Color(0xFF9B7BFF)],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_rounded,
                    color: Colors.white,
                    size: 42,
                  ),
                  SizedBox(height: 18),
                  Text(
                    'NusaKuis',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Uji pengetahuanmu tentang Universitas Nusa Putra!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Pilih Kategori',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Pilih topik yang ingin kamu mainkan.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 18),
            ...kategori.map((item) {
              final nama = item['nama'] as String;
              final ikon = item['ikon'] as IconData;
              final warna = item['warna'] as Color;

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: warna.withValues(alpha: 0.10),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(15),
                  leading: Hero(
                    tag: 'kategori-$nama',
                    child: CircleAvatar(
                      radius: 28,
                      backgroundColor: warna.withValues(alpha: 0.15),
                      child: Icon(ikon, color: warna, size: 30),
                    ),
                  ),
                  title: Text(
                    nama,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  subtitle: Text(item['deskripsi'] as String),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => KuisScreen(
                          kategori: nama,
                          ikon: ikon,
                          warna: warna,
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Belajar • Bermain • Berprestasi',
                style: TextStyle(
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
