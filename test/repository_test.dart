// Uji repository dengan database SQLite sungguhan (versi FFI, di laptop).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:aplikasi_akademik/models/mahasiswa.dart';
import 'package:aplikasi_akademik/services/data_exception.dart';
import 'package:aplikasi_akademik/services/database_helper.dart';
import 'package:aplikasi_akademik/services/mahasiswa_repository.dart';
import 'package:aplikasi_akademik/services/mata_kuliah_repository.dart';

void main() {
  const andi = Mahasiswa(
    nim: '2023004',
    nama: 'Andi Pratama',
    prodi: 'Sistem Informasi',
    email: 'andi@contoh.ac.id',
    semester: 1,
  );

  late DatabaseHelper helper;
  late MahasiswaRepository repo;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() {
    // Database sementara di memori: setiap uji mulai dari data awal.
    helper = DatabaseHelper(namaFile: inMemoryDatabasePath);
    repo = MahasiswaRepository(helper);
  });

  tearDown(() => helper.tutup());

  test('Data awal: tiga mahasiswa, urut nama', () async {
    final daftar = await repo.semua();
    expect(daftar.length, 3);
    expect(daftar.first.nama, 'Budi Santoso');
  });

  test('Create lalu Read', () async {
    await repo.tambah(andi);
    expect(await repo.jumlah(), 4);
    expect((await repo.cari('2023004'))?.nama, 'Andi Pratama');
  });

  test('NIM ganda ditolak dengan DataException', () async {
    await repo.tambah(andi);
    await expectLater(repo.tambah(andi), throwsA(isA<DataException>()));
  });

  test('Update hanya mengubah satu baris', () async {
    final rina = (await repo.cari('2023001'))!;
    await repo.ubah(rina.copyWith(semester: 6));
    expect((await repo.cari('2023001'))!.semester, 6);
    expect((await repo.cari('2023002'))!.semester, 5); // baris lain tetap
  });

  test('Delete', () async {
    await repo.hapus('2023002');
    expect(await repo.cari('2023002'), isNull);
    expect(await repo.jumlah(), 2);
  });

  test('Total SKS dihitung database', () async {
    expect(await MataKuliahRepository(helper).totalSks(), 7);
  });

  test('Data tetap ada setelah database ditutup dan dibuka lagi', () async {
    final folder = await Directory.systemTemp.createTemp('akademik_uji');
    final lokasi = join(folder.path, 'akademik.db');

    final pertama = DatabaseHelper(namaFile: lokasi);
    await MahasiswaRepository(pertama).tambah(andi);
    await pertama.tutup(); // seperti aplikasi ditutup

    final kedua = DatabaseHelper(namaFile: lokasi);
    final hasil = await MahasiswaRepository(kedua).cari('2023004');
    expect(hasil?.nama, 'Andi Pratama');
    await kedua.tutup();
    await folder.delete(recursive: true);
  });
}
