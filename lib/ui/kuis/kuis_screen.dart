
import 'package:flutter/material.dart';

import '../core/motion.dart';
import '../hasil/hasil_screen.dart';
import 'kuis_view_model.dart';
import 'widgets/bar_waktu.dart';
import 'widgets/pilihan_jawaban.dart';

class KuisScreen extends StatefulWidget {
  final String kategori;
  final IconData ikon;
  final Color warna;

  const KuisScreen({
    super.key,
    required this.kategori,
    required this.ikon,
    required this.warna,
  });

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen> {
  late final KuisViewModel viewModel;
  final GlobalKey<BarWaktuState> _barKey = GlobalKey<BarWaktuState>();

  @override
  void initState() {
    super.initState();
    viewModel = KuisViewModel(kategori: widget.kategori);
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  void _jawab(String? jawaban) {
    if (viewModel.sudahMenjawab) return;

    _barKey.currentState?.stop();
    viewModel.jawab(jawaban);
  }

  void _lanjut() {
    if (viewModel.selesai) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HasilScreen(
            kategori: widget.kategori,
            ikon: widget.ikon,
            warna: widget.warna,
            skor: viewModel.skor,
            totalSoal: viewModel.soalList.length,
          ),
        ),
      );
    } else {
      viewModel.lanjut();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
        animation: viewModel,
        builder: (context, child) {
          final vm = viewModel;
          final soal = vm.soalSekarang;

          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              title: Text(widget.kategori),
              centerTitle: true,
            ),
            body: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Row(
                    children: [
                      Hero(
                        tag: 'kategori-${widget.kategori}',
                        child: CircleAvatar(
                          radius: 29,
                          backgroundColor:
                              widget.warna.withValues(alpha: 0.15),
                          child: Icon(
                            widget.ikon,
                            color: widget.warna,
                            size: 30,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pertanyaan ${vm.currentIndex + 1} '
                              'dari ${vm.soalList.length}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            const Text(
                              'Jawab sebelum waktu habis!',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          const Text('SKOR'),
                          AnimatedSwitcher(
                            duration: Motion.duration(
                              context,
                              milliseconds: 350,
                            ),
                            child: Text(
                              '${vm.skor}',
                              key: ValueKey(vm.skor),
                              style: const TextStyle(
                                fontSize: 25,
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  BarWaktu(
                    key: _barKey,
                    nomorSoal: vm.currentIndex,
                    onWaktuHabis: () {
                      if (mounted && !viewModel.sudahMenjawab) {
                        viewModel.jawab(null);
                      }
                    },
                  ),
                  const SizedBox(height: 28),
                  AnimatedSwitcher(
                    duration: Motion.duration(
                      context,
                      milliseconds: 300,
                    ),
                    child: Container(
                      key: ValueKey(soal.id),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            widget.warna,
                            widget.warna.withValues(alpha: 0.75),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PERTANYAAN',
                            style: TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            soal.pertanyaan,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    'Pilih jawaban:',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ...soal.pilihan.map((pilihan) {
                    return PilihanJawaban(
                      teks: pilihan,
                      dipilih: vm.jawabanDipilih == pilihan,
                      sudahMenjawab: vm.sudahMenjawab,
                      benar: pilihan == soal.jawabanBenar,
                      onTap: () => _jawab(pilihan),
                    );
                  }),
                  if (vm.sudahMenjawab) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: vm.jawabanDipilih == soal.jawabanBenar
                            ? const Color(0xFFD8F8E5)
                            : const Color(0xFFFFE0E0),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        vm.jawabanDipilih == soal.jawabanBenar
                            ? '🎉 Benar! Jawabanmu tepat.'
                            : vm.jawabanDipilih == null
                                ? '⏰ Waktu habis! Jawaban yang benar: '
                                    '${soal.jawabanBenar}'
                                : 'Belum tepat. Jawaban benar: '
                                    '${soal.jawabanBenar}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        key: const Key('nextButton'),
                        onPressed: _lanjut,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.warna,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          vm.selesai ? 'Lihat Hasil' : 'Soal Berikutnya',
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
    );
  }
}
