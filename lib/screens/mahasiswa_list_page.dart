import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';
import '../services/data_exception.dart';
import '../services/mahasiswa_repository.dart';
import '../services/pengaturan.dart';
import '../widgets/dialog_konfirmasi.dart';
import '../widgets/kartu_mahasiswa.dart';
import '../widgets/tampilan_status.dart';
import 'mahasiswa_detail_page.dart';
import 'mahasiswa_form_page.dart';

/// Daftar mahasiswa yang tersinkron dengan database SQLite.
class MahasiswaListPage extends StatefulWidget {
  const MahasiswaListPage({super.key, required this.repository});

  final MahasiswaRepository repository;

  @override
  State<MahasiswaListPage> createState() => _MahasiswaListPageState();
}

class _MahasiswaListPageState extends State<MahasiswaListPage> {
  MahasiswaRepository get _repo => widget.repository;
  final _pengaturan = Pengaturan();

  // Tiga keadaan tampilan: sedang memuat, galat, atau berisi data.
  List<Mahasiswa> _daftar = [];
  bool _memuat = true;
  String? _galat;
  String _urutan = 'nama';

  @override
  void initState() {
    super.initState();
    _mulai();
  }

  Future<void> _mulai() async {
    _urutan = await _pengaturan.ambilUrutan(); // pengayaan
    await _muat();
  }

  /// READ: baca ulang data dari database lalu perbarui tampilan.
  Future<void> _muat() async {
    try {
      final data = await _repo.semua(urutan: _urutan);
      if (!mounted) return;
      setState(() {
        _daftar = data;
        _memuat = false;
        _galat = null;
      });
    } on DataException catch (e) {
      if (!mounted) return;
      setState(() {
        _memuat = false;
        _galat = e.pesan;
      });
    }
  }

  /// Menjalankan satu operasi tulis, lalu menyinkronkan tampilan.
  Future<void> _jalankan(Future<void> Function() operasi, String sukses) async {
    try {
      await operasi();
      await _muat();
      _info(sukses);
    } on DataException catch (e) {
      _info(e.pesan);
    }
  }

  /// CREATE
  Future<void> _tambah() async {
    final nimTerdaftar = await _repo.semuaNim();
    if (!mounted) return;
    final baru = await Navigator.push<Mahasiswa>(
      context,
      MaterialPageRoute(
        builder: (context) => MahasiswaFormPage(nimTerdaftar: nimTerdaftar),
      ),
    );
    if (baru == null) return;
    await _jalankan(() => _repo.tambah(baru), '${baru.nama} ditambahkan.');
  }

  /// UPDATE
  Future<void> _ubah(Mahasiswa lama) async {
    final diperbarui = await Navigator.push<Mahasiswa>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            MahasiswaFormPage(nimTerdaftar: const [], awal: lama),
      ),
    );
    if (diperbarui == null) return;
    await _jalankan(
      () => _repo.ubah(diperbarui),
      'Data ${diperbarui.nama} diperbarui.',
    );
  }

  /// DELETE
  Future<void> _hapus(Mahasiswa mhs) async {
    final yakin = await konfirmasiHapus(context, mhs.nama);
    if (!yakin) return;
    await _jalankan(() => _repo.hapus(mhs.nim), '${mhs.nama} dihapus.');
  }

  Future<void> _bukaDetail(Mahasiswa mhs) async {
    final aksi = await Navigator.push<AksiDetail>(
      context,
      MaterialPageRoute(
        builder: (context) => MahasiswaDetailPage(mahasiswa: mhs),
      ),
    );
    if (!mounted || aksi == null) return;
    switch (aksi) {
      case AksiDetail.ubah:
        await _ubah(mhs);
      case AksiDetail.hapus:
        await _hapus(mhs);
    }
  }

  /// Pengayaan: ganti urutan lalu simpan pilihan dengan shared_preferences.
  Future<void> _gantiUrutan() async {
    _urutan = _urutan == 'nama' ? 'nim' : 'nama';
    await _pengaturan.simpanUrutan(_urutan);
    await _muat();
  }

  void _info(String pesan) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  Widget _isi() {
    if (_memuat) {
      return const Center(child: CircularProgressIndicator());
    }
    final galat = _galat;
    if (galat != null) {
      return TampilanGalat(
        pesan: galat,
        onCobaLagi: () {
          setState(() => _memuat = true);
          _muat();
        },
      );
    }
    if (_daftar.isEmpty) {
      return const Center(
        child: Text(
          'Belum ada data mahasiswa.\nKetuk Tambah untuk menambah.',
          textAlign: TextAlign.center,
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      itemCount: _daftar.length,
      itemBuilder: (context, indeks) {
        final mhs = _daftar[indeks];
        return KartuMahasiswa(
          mahasiswa: mhs,
          onTap: () => _bukaDetail(mhs),
          onUbah: () => _ubah(mhs),
          onHapus: () => _hapus(mhs),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Data Mahasiswa (${_daftar.length})'),
        actions: [
          IconButton(
            tooltip: _urutan == 'nama' ? 'Urut: Nama' : 'Urut: NIM',
            icon: Icon(_urutan == 'nama' ? Icons.sort_by_alpha : Icons.numbers),
            onPressed: _gantiUrutan,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambah,
        icon: const Icon(Icons.person_add),
        label: const Text('Tambah'),
      ),
      body: _isi(),
    );
  }
}
