import 'package:sqflite/sqflite.dart';

import '../models/mahasiswa.dart';
import 'data_exception.dart';
import 'database_helper.dart';

/// Repository mahasiswa: satu-satunya tempat halaman mengakses tabel
/// `mahasiswa`. Nama method sama dengan MahasiswaService di Bab 7,
/// tetapi kini semuanya asinkron (mengembalikan Future).
class MahasiswaRepository {
  MahasiswaRepository(this._helper);

  final DatabaseHelper _helper;

  static const String _tabel = 'mahasiswa';

  /// READ semua data. [urutan] hanya boleh 'nama' atau 'nim'.
  Future<List<Mahasiswa>> semua({String urutan = 'nama'}) async {
    // Daftar putih: nilai dari luar tidak pernah ditempel langsung ke SQL.
    final orderBy = urutan == 'nim' ? 'nim' : 'nama COLLATE NOCASE';
    try {
      final db = await _helper.database;
      final baris = await db.query(_tabel, orderBy: orderBy);
      return baris.map((map) => Mahasiswa.fromMap(map)).toList();
    } on DatabaseException {
      throw const DataException('Gagal membaca data mahasiswa');
    }
  }

  /// READ satu data; null bila tidak ada.
  Future<Mahasiswa?> cari(String nim) async {
    final db = await _helper.database;
    final baris = await db.query(
      _tabel,
      where: 'nim = ?',
      whereArgs: [nim],
      limit: 1,
    );
    return baris.isEmpty ? null : Mahasiswa.fromMap(baris.first);
  }

  Future<int> jumlah() async {
    final db = await _helper.database;
    final hasil = await db.rawQuery('SELECT COUNT(*) FROM $_tabel');
    return Sqflite.firstIntValue(hasil) ?? 0;
  }

  Future<List<String>> semuaNim() async {
    final db = await _helper.database;
    final baris = await db.query(_tabel, columns: ['nim']);
    return baris.map((map) => map['nim'] as String).toList();
  }

  /// CREATE. NIM ganda ditolak oleh PRIMARY KEY di database.
  Future<void> tambah(Mahasiswa baru) async {
    final db = await _helper.database;
    try {
      await db.insert(
        _tabel,
        baru.toMap(),
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        throw DataException('NIM ${baru.nim} sudah terdaftar');
      }
      throw const DataException('Gagal menyimpan data mahasiswa');
    }
  }

  /// UPDATE berdasarkan NIM.
  Future<void> ubah(Mahasiswa diperbarui) async {
    final db = await _helper.database;
    final jumlahBaris = await db.update(
      _tabel,
      diperbarui.toMap(),
      where: 'nim = ?', // tanpa where, SEMUA baris ikut berubah!
      whereArgs: [diperbarui.nim],
    );
    if (jumlahBaris == 0) {
      throw DataException('NIM ${diperbarui.nim} tidak ditemukan');
    }
  }

  /// DELETE berdasarkan NIM.
  Future<void> hapus(String nim) async {
    final db = await _helper.database;
    await db.delete(_tabel, where: 'nim = ?', whereArgs: [nim]);
  }
}
