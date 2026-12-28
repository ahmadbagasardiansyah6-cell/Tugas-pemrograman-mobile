import 'package:sqflite/sqflite.dart';

import '../models/mata_kuliah.dart';
import 'data_exception.dart';
import 'database_helper.dart';

/// Repository mata kuliah (tabel `mata_kuliah`).
class MataKuliahRepository {
  MataKuliahRepository(this._helper);

  final DatabaseHelper _helper;

  static const String _tabel = 'mata_kuliah';

  Future<List<MataKuliah>> semua() async {
    try {
      final db = await _helper.database;
      final baris = await db.query(_tabel, orderBy: 'semester, kode');
      return baris.map((map) => MataKuliah.fromMap(map)).toList();
    } on DatabaseException {
      throw const DataException('Gagal membaca data mata kuliah');
    }
  }

  /// Jumlah seluruh SKS dihitung langsung oleh database.
  Future<int> totalSks() async {
    final db = await _helper.database;
    final hasil = await db.rawQuery('SELECT SUM(sks) FROM $_tabel');
    return Sqflite.firstIntValue(hasil) ?? 0;
  }

  Future<List<String>> semuaKode() async {
    final db = await _helper.database;
    final baris = await db.query(_tabel, columns: ['kode']);
    return baris.map((map) => map['kode'] as String).toList();
  }

  Future<void> tambah(MataKuliah baru) async {
    final db = await _helper.database;
    try {
      await db.insert(
        _tabel,
        baru.toMap(),
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        throw DataException('Kode ${baru.kode} sudah terdaftar');
      }
      throw const DataException('Gagal menyimpan data mata kuliah');
    }
  }

  Future<void> ubah(MataKuliah diperbarui) async {
    final db = await _helper.database;
    final jumlahBaris = await db.update(
      _tabel,
      diperbarui.toMap(),
      where: 'kode = ?',
      whereArgs: [diperbarui.kode],
    );
    if (jumlahBaris == 0) {
      throw DataException('Kode ${diperbarui.kode} tidak ditemukan');
    }
  }

  Future<void> hapus(String kode) async {
    final db = await _helper.database;
    await db.delete(_tabel, where: 'kode = ?', whereArgs: [kode]);
  }
}
