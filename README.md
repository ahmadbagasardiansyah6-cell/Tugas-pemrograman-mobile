# Aplikasi Akademik Mahasiswa – Penyimpanan Data Lokal (SQLite)

Kondisi proyek setelah materi **Penyimpanan Data Lokal dengan SQLite**
(Tugas 5) pada mata kuliah Pemrograman Mobile (SIF65005).
Data mahasiswa dan mata kuliah kini **tetap ada setelah aplikasi ditutup**.

## Struktur folder

```
lib/
├── main.dart                       MyApp + aktivasi SQLite desktop (FFI)
├── models/                         Mahasiswa, MataKuliah (fromMap, toMap, copyWith)
├── services/
│   ├── database_helper.dart        membuka akademik.db, CREATE TABLE, data awal
│   ├── mahasiswa_repository.dart   CRUD tabel mahasiswa (asinkron)
│   ├── mata_kuliah_repository.dart CRUD tabel mata_kuliah + total SKS
│   ├── data_exception.dart         galat ramah pengguna
│   ├── pengaturan.dart             pengayaan: shared_preferences
│   └── validasi.dart               aturan validasi form
├── screens/                        dashboard, daftar, form, detail, profil
└── widgets/                        kartu, kolom isian, dialog, ringkasan, tampilan galat
test/
├── model_test.dart                 uji model
├── repository_test.dart            uji CRUD + persistensi dengan SQLite (FFI)
└── widget_test.dart                uji validasi form
```

## Cara menjalankan

1. Ekstrak ZIP, buka terminal di folder `aplikasi_akademik`.
2. `flutter create --org id.ac.uinjambi .` (membuat folder platform; file yang ada tidak ditimpa)
3. `flutter pub get`
4. `flutter analyze` lalu `flutter test`
5. Jalankan di **emulator Android, HP, atau desktop** (Windows/Linux):
   `flutter run`

**Penting:**
- Proyek ini **tidak berjalan di web (Chrome)**.
- Setelah menambah package (sqflite dkk.), **hentikan aplikasi lalu `flutter run`
  ulang**. Hot Reload/Restart tidak cukup (MissingPluginException).
- Target desktop Windows memerlukan Visual Studio dengan beban kerja C++.

## Uji manual Tugas 5

| No | Langkah | Hasil yang diharapkan |
|----|---------|------------------------|
| 1 | Buka Data Mahasiswa | Indikator memuat sekilas, lalu 3 data (urut nama) |
| 2 | Tambah Andi (NIM 2023004) | Data muncul, SnackBar, Dashboard 4 |
| 3 | **Tutup aplikasi sepenuhnya, buka lagi** | **Andi masih ada** |
| 4 | Tambah NIM 2023004 lagi | "NIM sudah terdaftar" |
| 5 | Ubah semester Rina, hapus Budi (konfirmasi) | Tersimpan; tetap setelah dibuka ulang |
| 6 | CRUD mata kuliah | Total SKS ikut berubah dan tersimpan |
| 7 | (Pengayaan) Tombol urutan di AppBar, tutup–buka | Urutan tetap diingat |

## Mengulang dari data awal

Hapus aplikasi dari emulator/HP, lalu `flutter run` lagi. Tabel dan data awal
dibuat ulang karena `onCreate` hanya berjalan saat file database baru dibuat.

## Catatan

Kode belum dijalankan oleh penyusun. Periksa versi package di `pubspec.yaml`
dengan yang tersedia di lab, lalu jalankan `flutter analyze` dan `flutter test`.


tugas praktikum 5
