
import '../../domain/models/soal.dart';

class SoalRepository {
  final List<Soal> _soal = [
    // KATEGORI FAKULTAS
    Soal(
      id: 1,
      kategori: 'Fakultas',
      pertanyaan: 'Apa kepanjangan dari Universitas Nusa Putra?',
      pilihan: [
        'Universitas Nusa Putra',
        'Universitas Nusantara Putra',
        'Universitas Nasional Putra',
        'Universitas Nusa Pertiwi',
      ],
      jawabanBenar: 'Universitas Nusa Putra',
    ),
    Soal(
      id: 2,
      kategori: 'Fakultas',
      pertanyaan: 'Fakultas yang berkaitan dengan bidang teknologi adalah?',
      pilihan: [
        'Fakultas Teknik, Komputer dan Desain',
        'Fakultas Pertanian',
        'Fakultas Kedokteran',
        'Fakultas Hukum',
      ],
      jawabanBenar: 'Fakultas Teknik, Komputer dan Desain',
    ),
    Soal(
      id: 3,
      kategori: 'Fakultas',
      pertanyaan: 'Program studi yang mempelajari pengembangan perangkat lunak adalah?',
      pilihan: [
        'Teknik Informatika',
        'Manajemen',
        'Akuntansi',
        'Pendidikan',
      ],
      jawabanBenar: 'Teknik Informatika',
    ),

    // KATEGORI FASILITAS
    Soal(
      id: 4,
      kategori: 'Fasilitas',
      pertanyaan: 'Fasilitas kampus yang digunakan untuk membaca buku adalah?',
      pilihan: [
        'Perpustakaan',
        'Kantin',
        'Lapangan',
        'Tempat parkir',
      ],
      jawabanBenar: 'Perpustakaan',
    ),
    Soal(
      id: 5,
      kategori: 'Fasilitas',
      pertanyaan: 'Tempat mahasiswa mengikuti kegiatan belajar mengajar adalah?',
      pilihan: [
        'Ruang kelas',
        'Tempat parkir',
        'Gudang',
        'Lapangan parkir',
      ],
      jawabanBenar: 'Ruang kelas',
    ),
    Soal(
      id: 6,
      kategori: 'Fasilitas',
      pertanyaan: 'Fasilitas yang mendukung akses internet kampus adalah?',
      pilihan: [
        'Wi-Fi',
        'Kantin',
        'Lapangan',
        'Toilet',
      ],
      jawabanBenar: 'Wi-Fi',
    ),

    // KATEGORI SEJARAH
    Soal(
      id: 7,
      kategori: 'Sejarah',
      pertanyaan: 'Universitas Nusa Putra berada di wilayah mana?',
      pilihan: [
        'Sukabumi',
        'Bandung',
        'Jakarta',
        'Bogor',
      ],
      jawabanBenar: 'Sukabumi',
    ),
    Soal(
      id: 8,
      kategori: 'Sejarah',
      pertanyaan: 'Apa nama institusi pendidikan tinggi yang menjadi topik kuis ini?',
      pilihan: [
        'Universitas Nusa Putra',
        'Universitas Indonesia',
        'Institut Teknologi Bandung',
        'Universitas Padjadjaran',
      ],
      jawabanBenar: 'Universitas Nusa Putra',
    ),
    Soal(
      id: 9,
      kategori: 'Sejarah',
      pertanyaan: 'Apa nama singkat yang digunakan untuk Universitas Nusa Putra?',
      pilihan: [
        'Nusa Putra',
        'Nusa Bangsa',
        'Nusa Jaya',
        'Nusa Mandiri',
      ],
      jawabanBenar: 'Nusa Putra',
    ),
  ];

  List<String> get kategori => [
        'Fakultas',
        'Fasilitas',
        'Sejarah',
      ];

  List<Soal> getSoalByKategori(String kategori) {
    return _soal
        .where((soal) => soal.kategori == kategori)
        .toList();
  }
}
