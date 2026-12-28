import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';

/// Kartu satu mahasiswa dengan tombol Ubah (pensil) dan Hapus (sampah).
///
/// Kartu tidak tahu apa yang terjadi saat tombol ditekan; ia hanya
/// memanggil callback dari halaman induk.
class KartuMahasiswa extends StatelessWidget {
  const KartuMahasiswa({
    super.key,
    required this.mahasiswa,
    required this.onTap,
    required this.onUbah,
    required this.onHapus,
  });

  final Mahasiswa mahasiswa;
  final VoidCallback onTap;
  final VoidCallback onUbah;
  final VoidCallback onHapus;

  @override
  Widget build(BuildContext context) {
    final nama = mahasiswa.nama;
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          child: Text(nama.isEmpty ? '?' : nama[0].toUpperCase()),
        ),
        title: Text(nama),
        subtitle: Text('NIM ${mahasiswa.nim} · Semester ${mahasiswa.semester}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Ubah',
              icon: const Icon(Icons.edit_outlined),
              onPressed: onUbah,
            ),
            IconButton(
              tooltip: 'Hapus',
              icon: const Icon(Icons.delete_outline),
              onPressed: onHapus,
            ),
          ],
        ),
      ),
    );
  }
}
