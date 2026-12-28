import 'package:flutter/material.dart';

import '../models/mata_kuliah.dart';
import '../services/data_exception.dart';
import '../services/mata_kuliah_repository.dart';
import '../widgets/dialog_konfirmasi.dart';
import '../widgets/tampilan_status.dart';
import 'mata_kuliah_form_page.dart';

/// Daftar mata kuliah yang tersinkron dengan database SQLite.
class MataKuliahListPage extends StatefulWidget {
  const MataKuliahListPage({super.key, required this.repository});

  final MataKuliahRepository repository;

  @override
  State<MataKuliahListPage> createState() => _MataKuliahListPageState();
}

class _MataKuliahListPageState extends State<MataKuliahListPage> {
  MataKuliahRepository get _repo => widget.repository;

  List<MataKuliah> _daftar = [];
  int _totalSks = 0;
  bool _memuat = true;
  String? _galat;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    try {
      final data = await _repo.semua();
      final sks = await _repo.totalSks();
      if (!mounted) return;
      setState(() {
        _daftar = data;
        _totalSks = sks;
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

  Future<void> _jalankan(Future<void> Function() operasi, String sukses) async {
    try {
      await operasi();
      await _muat();
      _info(sukses);
    } on DataException catch (e) {
      _info(e.pesan);
    }
  }

  Future<void> _tambah() async {
    final kodeTerdaftar = await _repo.semuaKode();
    if (!mounted) return;
    final baru = await Navigator.push<MataKuliah>(
      context,
      MaterialPageRoute(
        builder: (context) => MataKuliahFormPage(kodeTerdaftar: kodeTerdaftar),
      ),
    );
    if (baru == null) return;
    await _jalankan(() => _repo.tambah(baru), '${baru.nama} ditambahkan.');
  }

  Future<void> _ubah(MataKuliah lama) async {
    final diperbarui = await Navigator.push<MataKuliah>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            MataKuliahFormPage(kodeTerdaftar: const [], awal: lama),
      ),
    );
    if (diperbarui == null) return;
    await _jalankan(
      () => _repo.ubah(diperbarui),
      'Data ${diperbarui.nama} diperbarui.',
    );
  }

  Future<void> _hapus(MataKuliah mk) async {
    final yakin = await konfirmasiHapus(context, mk.nama);
    if (!yakin) return;
    await _jalankan(() => _repo.hapus(mk.kode), '${mk.nama} dihapus.');
  }

  void _info(String pesan) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  Widget _isi() {
    if (_memuat) return const Center(child: CircularProgressIndicator());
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
      return const Center(child: Text('Belum ada data mata kuliah.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      itemCount: _daftar.length,
      itemBuilder: (context, indeks) {
        final mk = _daftar[indeks];
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text('${mk.sks}')),
            title: Text(mk.nama),
            subtitle: Text('${mk.kode} · Semester ${mk.semester} · ${mk.dosen}'),
            onTap: () => _ubah(mk),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Ubah',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => _ubah(mk),
                ),
                IconButton(
                  tooltip: 'Hapus',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _hapus(mk),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mata Kuliah (${_daftar.length}) · $_totalSks SKS'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambah,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: _isi(),
    );
  }
}
