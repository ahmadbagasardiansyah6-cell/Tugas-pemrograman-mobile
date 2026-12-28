import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';
import '../widgets/baris_info.dart';

/// Aksi yang dipilih pengguna di halaman Detail, dikembalikan ke daftar.
enum AksiDetail { ubah, hapus }

/// Detail satu mahasiswa. Halaman ini tidak mengubah data sendiri;
/// ia mengembalikan pilihan pengguna (ubah/hapus) ke halaman daftar.
class MahasiswaDetailPage extends StatelessWidget {
  const MahasiswaDetailPage({super.key, required this.mahasiswa});

  final Mahasiswa mahasiswa;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Mahasiswa')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Dengan model, nama field dicek saat kompilasi (tidak bisa salah ketik).
            BarisInfo(label: 'Nama', nilai: mahasiswa.nama),
            BarisInfo(label: 'NIM', nilai: mahasiswa.nim),
            BarisInfo(label: 'Program Studi', nilai: mahasiswa.prodi),
            BarisInfo(label: 'Semester', nilai: '${mahasiswa.semester}'),
            BarisInfo(label: 'Email', nilai: mahasiswa.email),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context, AksiDetail.ubah),
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Ubah Data'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context, AksiDetail.hapus),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus Data'),
            ),
          ],
        ),
      ),
    );
  }
}
