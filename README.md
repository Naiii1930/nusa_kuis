
# NusaKuis 🎓

NusaKuis merupakan aplikasi kuis sederhana untuk menguji pengetahuan mahasiswa mengenai Universitas Nusa Putra.

## Fitur Aplikasi

- Kategori Fakultas, Fasilitas, dan Sejarah.
- Pertanyaan dengan empat pilihan jawaban.
- Umpan balik jawaban benar dan salah.
- Sistem skor otomatis.
- Timer pengerjaan selama 15 detik.
- Animasi Hero antarhalaman.
- AnimatedContainer untuk perubahan warna jawaban.
- AnimatedSwitcher untuk perubahan skor.
- TweenAnimationBuilder untuk animasi skor akhir.
- Tombol untuk mengulang kuis.

## Teknologi

- Flutter
- Dart
- Material Design 3

## Struktur Project

```text
lib/
├── main.dart
├── domain/
│   └── models/
│       └── soal.dart
├── data/
│   └── repositories/
│       └── soal_repository.dart
└── ui/
    ├── core/
    │   └── motion.dart
    ├── kategori/
    │   └── kategori_screen.dart
    ├── kuis/
    │   ├── kuis_view_model.dart
    │   ├── kuis_screen.dart
    │   └── widgets/
    │       ├── pilihan_jawaban.dart
    │       └── bar_waktu.dart
    └── hasil/
        └── hasil_screen.dart

test/
└── widget/
    └── animasi_test.dart
```

## Screenshot Aplikasi

### Halaman Kategori
![Kategori](screenshots/kategori.png)

### Halaman Kuis
![Kuis](screenshots/kuis.png)

### Halaman Hasil
![Hasil](screenshots/hasil.png)

## Rekaman Animasi

![Demo Animasi](screenshots/demo.gif)

Rekaman memperlihatkan animasi perubahan warna jawaban, bar waktu, dan perpindahan Hero.

## Pengujian

Menjalankan widget test:

```bash
flutter test test/widget/animasi_test.dart
```

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

---
Dibuat sebagai tugas praktikum Flutter.
