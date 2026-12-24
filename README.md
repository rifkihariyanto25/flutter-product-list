# Daftar Produk Flutter

Aplikasi Flutter yang menampilkan nama dan harga produk dari REST API Laravel. Proyek ini berpasangan dengan [laravel_tugastigabelas](https://github.com/rifkihariyanto25/laravel_tugastigabelas).

## Fitur

- Pengambilan data produk melalui HTTP
- Indikator pemuatan dan pesan saat data kosong

## Teknologi

- Flutter (Dart SDK 3.7)
- `http`

## Cara Menjalankan

Prasyarat: Flutter dengan Dart SDK 3.7 atau lebih baru, serta backend Laravel yang sedang berjalan.

Ubah alamat API pada fungsi `fetchProduct` di `lib/main.dart` sesuai alamat backend.

```bash
git clone https://github.com/rifkihariyanto25/flutter_tugastigabelas.git
cd flutter_tugastigabelas
flutter pub get
flutter run
```

## Catatan

- Aplikasi membaca daftar produk dari kunci `list`, sedangkan backend saat ini mengirimnya dalam kunci `data`. Samakan kedua kunci tersebut agar data tampil.
