
import 'package:flutter/foundation.dart';

import '../../data/repositories/soal_repository.dart';
import '../../domain/models/soal.dart';

class KuisViewModel extends ChangeNotifier {
  final List<Soal> soalList;

  int currentIndex = 0;
  int skor = 0;
  String? jawabanDipilih;
  bool sudahMenjawab = false;

  KuisViewModel({
    required String kategori,
    SoalRepository? repository,
  }) : soalList = (repository ?? SoalRepository())
            .getSoalByKategori(kategori);

  Soal get soalSekarang => soalList[currentIndex];

  bool get selesai => currentIndex >= soalList.length - 1;

  void jawab(String? jawaban) {
    if (sudahMenjawab) return;

    jawabanDipilih = jawaban;
    sudahMenjawab = true;

    if (jawaban == soalSekarang.jawabanBenar) {
      skor++;
    }

    notifyListeners();
  }

  void lanjut() {
    if (!selesai) {
      currentIndex++;
      jawabanDipilih = null;
      sudahMenjawab = false;
      notifyListeners();
    }
  }

  void ulangi() {
    currentIndex = 0;
    skor = 0;
    jawabanDipilih = null;
    sudahMenjawab = false;
    notifyListeners();
  }
}
