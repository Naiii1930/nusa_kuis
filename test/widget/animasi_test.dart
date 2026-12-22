
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kuis/ui/kuis/widgets/pilihan_jawaban.dart';

void main() {
  testWidgets('Pilihan jawaban berubah menjadi hijau ketika benar',
      (tester) async {
    bool sudahMenjawab = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              return PilihanJawaban(
                teks: 'Universitas Nusa Putra',
                dipilih: sudahMenjawab,
                sudahMenjawab: sudahMenjawab,
                benar: true,
                onTap: () {
                  setState(() {
                    sudahMenjawab = true;
                  });
                },
              );
            },
          ),
        ),
      ),
    );

    expect(find.text('Universitas Nusa Putra'), findsOneWidget);

    // Memulai animasi perubahan warna.
    await tester.tap(find.text('Universitas Nusa Putra'));

    // Memeriksa ketika animasi masih berjalan.
    await tester.pump(const Duration(milliseconds: 150));

    expect(find.byType(AnimatedContainer), findsOneWidget);

    // Menunggu animasi selesai.
    await tester.pumpAndSettle();

    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );

    final decoration = container.decoration as BoxDecoration;

    expect(decoration.color, const Color(0xFFD8F8E5));
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });

  testWidgets('Pilihan jawaban salah berubah menjadi merah',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PilihanJawaban(
            teks: 'Jawaban salah',
            dipilih: true,
            sudahMenjawab: true,
            benar: false,
            onTap: _tidakMelakukanApaApa,
          ),
        ),
      ),
    );

    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );

    final decoration = container.decoration as BoxDecoration;

    expect(decoration.color, const Color(0xFFFFE0E0));
    expect(find.byIcon(Icons.cancel), findsOneWidget);
  });
}

void _tidakMelakukanApaApa() {}
