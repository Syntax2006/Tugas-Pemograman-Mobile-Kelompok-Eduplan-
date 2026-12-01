# KickOff Modular Flutter

Demo aplikasi booking lapangan mini soccer dengan struktur kode modular.

## Menjalankan di Chrome (Windows)

Pastikan Flutter SDK sudah terpasang dan perintah `flutter --version` berjalan di terminal.

Dari folder project ini, jalankan:

```powershell
flutter create . --platforms web
flutter pub get
flutter analyze
flutter run -d chrome
```

Perintah `flutter create . --platforms web` menambahkan konfigurasi platform web tanpa mengganti kode di folder `lib`.

## Struktur kode

- `lib/main.dart`: titik masuk aplikasi.
- `lib/models/field.dart`: model data lapangan.
- `lib/data/sample_fields.dart`: data contoh lapangan.
- `lib/theme/app_theme.dart`: tema dan warna aplikasi.
- `lib/widgets/`: komponen UI yang dapat digunakan ulang.
- `lib/screens/`: halaman aplikasi.

## Batasan demo

Data lapangan masih berupa data contoh lokal. Riwayat booking hanya disimpan di memori selama aplikasi berjalan. Belum ada backend/database, autentikasi, pemeriksaan ketersediaan slot secara real-time, atau integrasi pembayaran sungguhan.

## Catatan kompatibilitas

Project ini menggunakan Dart SDK minimal 3.6.0 dan `Color.withValues`, sehingga gunakan Flutter SDK yang menyertakan Dart 3.6 atau lebih baru.
