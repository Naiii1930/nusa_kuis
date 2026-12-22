
import 'package:flutter/material.dart';

import '../core/motion.dart';
import '../kategori/kategori_screen.dart';
import '../kuis/kuis_screen.dart';

class HasilScreen extends StatelessWidget {
  final String kategori;
  final IconData ikon;
  final Color warna;
  final int skor;
  final int totalSoal;

  const HasilScreen({
    super.key,
    required this.kategori,
    required this.ikon,
    required this.warna,
    required this.skor,
    required this.totalSoal,
  });

  @override
  Widget build(BuildContext context) {
    final persentase = totalSoal == 0 ? 0 : (skor / totalSoal * 100).round();

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: warna.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.emoji_events_rounded,
                    color: warna,
                    size: 75,
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'Kuis Selesai!',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Kategori $kategori',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 35),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [warna, warna.withValues(alpha: 0.75)],
                    ),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'SKOR AKHIR',
                        style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 15),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: 0,
                          end: skor.toDouble(),
                        ),
                        duration: Motion.duration(
                          context,
                          milliseconds: 1500,
                        ),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) {
                          return Text(
                            '${value.round()} / $totalSoal',
                            key: const Key('animatedFinalScore'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Nilai: $persentase%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  persentase >= 80
                      ? '🏆 Luar biasa! Pengetahuan kampusmu hebat!'
                      : persentase >= 50
                          ? '👏 Bagus! Terus tingkatkan pengetahuanmu.'
                          : '💪 Tetap semangat, coba lagi ya!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 35),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    key: const Key('repeatButton'),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => KuisScreen(
                            kategori: kategori,
                            ikon: ikon,
                            warna: warna,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Ulangi Kuis'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: warna,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 17),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const KategoriScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.home_rounded),
                  label: const Text('Kembali ke Kategori'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
