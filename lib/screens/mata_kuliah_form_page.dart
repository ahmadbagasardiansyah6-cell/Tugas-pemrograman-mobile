import 'package:flutter/material.dart';

import '../models/mata_kuliah.dart';
import '../services/validasi.dart';
import '../widgets/kolom_teks.dart';

/// Form tambah dan ubah mata kuliah. [awal] null = mode tambah.
class MataKuliahFormPage extends StatefulWidget {
  const MataKuliahFormPage({
    super.key,
    required this.kodeTerdaftar,
    this.awal,
  });

  final List<String> kodeTerdaftar;
  final MataKuliah? awal;

  @override
  State<MataKuliahFormPage> createState() => _MataKuliahFormPageState();
}

class _MataKuliahFormPageState extends State<MataKuliahFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _kodeController;
  late final TextEditingController _namaController;
  late final TextEditingController _sksController;
  late final TextEditingController _dosenController;
  late final TextEditingController _semesterController;
  AutovalidateMode _modeValidasi = AutovalidateMode.disabled;

  bool get _modeUbah => widget.awal != null;

  @override
  void initState() {
    super.initState();
    final awal = widget.awal;
    _kodeController = TextEditingController(text: awal?.kode ?? '');
    _namaController = TextEditingController(text: awal?.nama ?? '');
    _sksController = TextEditingController(
      text: awal == null ? '' : '${awal.sks}',
    );
    _dosenController = TextEditingController(text: awal?.dosen ?? '');
    _semesterController = TextEditingController(
      text: awal == null ? '' : '${awal.semester}',
    );
  }

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _sksController.dispose();
    _dosenController.dispose();
    _semesterController.dispose();
    super.dispose();
  }

  void _simpan() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      setState(() => _modeValidasi = AutovalidateMode.onUserInteraction);
      return;
    }
    final sks = int.parse(_sksController.text.trim());
    final semester = int.parse(_semesterController.text.trim());
    final awal = widget.awal;
    final hasil = awal == null
        ? MataKuliah(
            kode: _kodeController.text.trim(),
            nama: _namaController.text.trim(),
            sks: sks,
            dosen: _dosenController.text.trim(),
            semester: semester,
          )
        : awal.copyWith(
            nama: _namaController.text.trim(),
            sks: sks,
            dosen: _dosenController.text.trim(),
            semester: semester,
          );
    Navigator.pop(context, hasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_modeUbah ? 'Ubah Mata Kuliah' : 'Tambah Mata Kuliah'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: _modeValidasi,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              KolomTeks(
                controller: _kodeController,
                label: 'Kode',
                hint: 'mis. SIF65005',
                ikon: Icons.tag,
                autofocus: !_modeUbah,
                kapital: TextCapitalization.characters,
                maxLength: 8,
                aktif: !_modeUbah,
                validator: _modeUbah
                    ? validasiKodeMk
                    : (nilai) => validasiKodeMkUnik(nilai, widget.kodeTerdaftar),
              ),
              KolomTeks(
                controller: _namaController,
                label: 'Nama mata kuliah',
                ikon: Icons.menu_book,
                autofocus: _modeUbah,
                kapital: TextCapitalization.words,
                validator: (nilai) => validasiWajib(nilai, 'Nama mata kuliah'),
              ),
              KolomTeks(
                controller: _sksController,
                label: 'SKS',
                hint: '1 sampai 6',
                ikon: Icons.numbers,
                keyboard: TextInputType.number,
                hanyaAngka: true,
                maxLength: 1,
                validator: validasiSks,
              ),
              KolomTeks(
                controller: _semesterController,
                label: 'Semester',
                hint: '1 sampai 14',
                ikon: Icons.school,
                keyboard: TextInputType.number,
                hanyaAngka: true,
                maxLength: 2,
                validator: validasiSemester,
              ),
              KolomTeks(
                controller: _dosenController,
                label: 'Dosen pengampu',
                ikon: Icons.person_outline,
                kapital: TextCapitalization.words,
                terakhir: true,
                onSelesai: _simpan,
                validator: (nilai) => validasiWajib(nilai, 'Dosen pengampu'),
              ),
              FilledButton.icon(
                onPressed: _simpan,
                icon: const Icon(Icons.save),
                label: Text(_modeUbah ? 'Simpan Perubahan' : 'Simpan'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
                label: const Text('Batal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
