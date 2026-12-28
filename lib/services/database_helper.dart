import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Pembuka dan pengelola database SQLite aplikasi.
///
/// Database dibuka sekali (lazy) lalu dipakai ulang. Tabel dan data awal
/// dibuat di [_buatTabel], yang hanya dijalankan saat file database
/// belum ada di perangkat.
class DatabaseHelper {
  DatabaseHelper({this.namaFile = 'akademik.db'});

  /// Nama file database. Untuk pengujian dapat diisi
  /// `inMemoryDatabasePath` (database sementara di memori).
  final String namaFile;

  static const int versi = 1;

  Database? _db;

  /// Database yang siap dipakai. Dibuka saat pertama kali diminta.
  Future<Database> get database async {
    return _db ??= await _buka();
  }

  Future<Database> _buka() async {
    final lokasi = namaFile == inMemoryDatabasePath
        ? namaFile
        : join(await getDatabasesPath(), namaFile);
    return openDatabase(lokasi, version: versi, onCreate: _buatTabel);
  }

  /// Dijalankan sekali, saat database baru dibuat.
  Future<void> _buatTabel(Database db, int versi) async {
    await db.execute('''
      CREATE TABLE mahasiswa (
        nim TEXT PRIMARY KEY,
        nama TEXT NOT NULL,
        prodi TEXT NOT NULL,
        email TEXT NOT NULL,
        semester INTEGER NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE mata_kuliah (
        kode TEXT PRIMARY KEY,
        nama TEXT NOT NULL,
        sks INTEGER NOT NULL,
        dosen TEXT NOT NULL,
        semester INTEGER NOT NULL
      )
    ''');
    // Data awal dimasukkan sekaligus dengan batch.
    final batch = db.batch();
    for (final baris in dataAwalMahasiswa) {
      batch.insert('mahasiswa', baris);
    }
    for (final baris in dataAwalMataKuliah) {
      batch.insert('mata_kuliah', baris);
    }
    await batch.commit(noResult: true);
  }

  /// Menutup database (dipakai terutama saat pengujian).
  Future<void> tutup() async {
    await _db?.close();
    _db = null;
  }

  static const List<Map<String, Object>> dataAwalMahasiswa = [
    {
      'nim': '2023001',
      'nama': 'Rina Amelia',
      'prodi': 'Sistem Informasi',
      'email': 'rina@contoh.ac.id',
      'semester': 5,
    },
    {
      'nim': '2023002',
      'nama': 'Budi Santoso',
      'prodi': 'Sistem Informasi',
      'email': 'budi@contoh.ac.id',
      'semester': 5,
    },
    {
      'nim': '2023003',
      'nama': 'Siti Rahma',
      'prodi': 'Sistem Informasi',
      'email': 'siti@contoh.ac.id',
      'semester': 3,
    },
  ];

  static const List<Map<String, Object>> dataAwalMataKuliah = [
    {
      'kode': 'SIF65005',
      'nama': 'Pemrograman Mobile',
      'sks': 4,
      'dosen': 'Dosen A',
      'semester': 5,
    },
    {
      'kode': 'SIF63004',
      'nama': 'Basis Data Lanjut',
      'sks': 3,
      'dosen': 'Dosen B',
      'semester': 5,
    },
  ];
}
