import 'package:flutter/material.dart';

/// Menampilkan dialog konfirmasi hapus.
/// Mengembalikan true bila pengguna memilih Hapus, false bila batal.
Future<bool> konfirmasiHapus(BuildContext context, String namaData) async {
  final hasil = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.warning_amber_rounded),
      title: const Text('Hapus data?'),
      content: Text(
        'Data "$namaData" akan dihapus dan tidak dapat dikembalikan.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Hapus'),
        ),
      ],
    ),
  );
  // Dialog ditutup dengan mengetuk di luar kotak = null = batal.
  return hasil ?? false;
}
