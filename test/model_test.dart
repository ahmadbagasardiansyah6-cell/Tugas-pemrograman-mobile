// Uji model data: factory constructor, toMap, copyWith.
import 'package:flutter_test/flutter_test.dart';

import 'package:aplikasi_akademik/models/mahasiswa.dart';
import 'package:aplikasi_akademik/models/mata_kuliah.dart';

void main() {
  test('Mahasiswa.fromMap mengubah semester teks menjadi int', () {
    final mhs = Mahasiswa.fromMap({
      'nim': '2023009',
      'nama': 'Dewi Lestari',
      'prodi': 'Sistem Informasi',
      'email': 'dewi@contoh.ac.id',
      'semester': '3',
    });
    expect(mhs.semester, 3);
    expect(mhs.toMap()['semester'], 3);
  });

  test('toMap lalu fromMap menghasilkan data yang sama', () {
    const asli = Mahasiswa(
      nim: '2023010',
      nama: 'Eko Prasetyo',
      prodi: 'Sistem Informasi',
      email: 'eko@contoh.ac.id',
      semester: 1,
    );
    final salinan = Mahasiswa.fromMap(asli.toMap());
    expect(salinan.nim, asli.nim);
    expect(salinan.nama, asli.nama);
  });

  test('copyWith mengganti field tetapi NIM tetap', () {
    const asli = Mahasiswa(
      nim: '2023011',
      nama: 'Fajar',
      prodi: 'Sistem Informasi',
      email: 'fajar@contoh.ac.id',
      semester: 2,
    );
    final baru = asli.copyWith(semester: 3);
    expect(baru.nim, '2023011');
    expect(baru.semester, 3);
    expect(asli.semester, 2); // objek lama tidak berubah
  });

  test('MataKuliah.fromMap', () {
    final mk = MataKuliah.fromMap(
      {
        'kode': 'SIF65005',
        'nama': 'Pemrograman Mobile',
        'sks': 4,
        'dosen': 'A',
        'semester': '5',
      },
    );
    expect(mk.sks, 4);
    expect(mk.semester, 5);
  });
}
