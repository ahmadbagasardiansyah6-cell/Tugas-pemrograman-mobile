import 'package:flutter/material.dart';

import '../services/database_helper.dart';
import '../services/mahasiswa_repository.dart';
import '../services/mata_kuliah_repository.dart';
import '../widgets/kotak_ringkasan.dart';
import 'mahasiswa_list_page.dart';
import 'mata_kuliah_list_page.dart';
import 'profil_page.dart';

/// Halaman awal: ringkasan dari database dan menu.
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, required this.database});

  final DatabaseHelper database;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Repository dibuat sekali, memakai DatabaseHelper yang sama.
  late final _mahasiswaRepo = MahasiswaRepository(widget.database);
  late final _mataKuliahRepo = MataKuliahRepository(widget.database);

  int? _jumlahMahasiswa; // null = sedang dimuat
  int? _totalSks;

  @override
  void initState() {
    super.initState();
    _muatRingkasan();
  }

  Future<void> _muatRingkasan() async {
    final jumlah = await _mahasiswaRepo.jumlah();
    final sks = await _mataKuliahRepo.totalSks();
    if (!mounted) return;
    setState(() {
      _jumlahMahasiswa = jumlah;
      _totalSks = sks;
    });
  }

  Future<void> _buka(Widget halaman) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => halaman),
    );
    // Data bisa berubah di halaman lain; baca ulang ringkasan dari database.
    await _muatRingkasan();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Akademik'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: KotakRingkasan(
                  label: 'Mahasiswa',
                  nilai: '${_jumlahMahasiswa ?? '…'}',
                  ikon: Icons.people,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: KotakRingkasan(
                  label: 'Total SKS',
                  nilai: '${_totalSks ?? '…'}',
                  ikon: Icons.menu_book,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Data Mahasiswa'),
              subtitle: const Text('Tersimpan permanen di perangkat'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _buka(MahasiswaListPage(repository: _mahasiswaRepo)),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.menu_book),
              title: const Text('Data Mata Kuliah'),
              subtitle: const Text('Tersimpan permanen di perangkat'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  _buka(MataKuliahListPage(repository: _mataKuliahRepo)),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profil Saya'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _buka(const ProfilPage()),
            ),
          ),
        ],
      ),
    );
  }
}
