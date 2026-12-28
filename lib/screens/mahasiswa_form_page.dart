import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';
import '../services/validasi.dart';
import '../widgets/kolom_teks.dart';

/// Form tambah dan ubah mahasiswa.
/// [awal] null = mode tambah; berisi data = mode ubah.
class MahasiswaFormPage extends StatefulWidget {
  const MahasiswaFormPage({
    super.key,
    required this.nimTerdaftar,
    this.awal,
  });

  final List<String> nimTerdaftar;
  final Mahasiswa? awal;

  @override
  State<MahasiswaFormPage> createState() => _MahasiswaFormPageState();
}

class _MahasiswaFormPageState extends State<MahasiswaFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nimController;
  late final TextEditingController _namaController;
  late final TextEditingController _prodiController;
  late final TextEditingController _emailController;
  late final TextEditingController _semesterController;
  AutovalidateMode _modeValidasi = AutovalidateMode.disabled;

  bool get _modeUbah => widget.awal != null;

  @override
  void initState() {
    super.initState();
    // Mode ubah: kolom langsung terisi data lama.
    final awal = widget.awal;
    _nimController = TextEditingController(text: awal?.nim ?? '');
    _namaController = TextEditingController(text: awal?.nama ?? '');
    _prodiController = TextEditingController(text: awal?.prodi ?? '');
    _emailController = TextEditingController(text: awal?.email ?? '');
    _semesterController = TextEditingController(
      text: awal == null ? '' : '${awal.semester}',
    );
  }

  @override
  void dispose() {
    _nimController.dispose();
    _namaController.dispose();
    _prodiController.dispose();
    _emailController.dispose();
    _semesterController.dispose();
    super.dispose();
  }

  void _simpan() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      setState(() => _modeValidasi = AutovalidateMode.onUserInteraction);
      return;
    }
    final semester = int.parse(_semesterController.text.trim());
    final awal = widget.awal;
    final hasil = awal == null
        ? Mahasiswa(
            nim: _nimController.text.trim(),
            nama: _namaController.text.trim(),
            prodi: _prodiController.text.trim(),
            email: _emailController.text.trim(),
            semester: semester,
          )
        : awal.copyWith(
            nama: _namaController.text.trim(),
            prodi: _prodiController.text.trim(),
            email: _emailController.text.trim(),
            semester: semester,
          );
    Navigator.pop(context, hasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_modeUbah ? 'Ubah Mahasiswa' : 'Tambah Mahasiswa'),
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
                controller: _namaController,
                label: 'Nama lengkap',
                ikon: Icons.person,
                autofocus: true,
                kapital: TextCapitalization.words,
                validator: validasiNama,
              ),
              KolomTeks(
                controller: _nimController,
                label: 'NIM',
                hint: _modeUbah ? 'NIM tidak dapat diubah' : 'hanya angka',
                ikon: Icons.badge,
                keyboard: TextInputType.number,
                hanyaAngka: true,
                maxLength: 12,
                aktif: !_modeUbah,
                validator: _modeUbah
                    ? validasiNim
                    : (nilai) => validasiNimUnik(nilai, widget.nimTerdaftar),
              ),
              KolomTeks(
                controller: _prodiController,
                label: 'Program Studi',
                ikon: Icons.account_balance,
                kapital: TextCapitalization.words,
                validator: (nilai) => validasiWajib(nilai, 'Program Studi'),
              ),
              KolomTeks(
                controller: _emailController,
                label: 'Email',
                hint: 'nama@kampus.ac.id',
                ikon: Icons.email,
                keyboard: TextInputType.emailAddress,
                validator: validasiEmail,
              ),
              KolomTeks(
                controller: _semesterController,
                label: 'Semester',
                hint: '1 sampai 14',
                ikon: Icons.school,
                keyboard: TextInputType.number,
                hanyaAngka: true,
                maxLength: 2,
                terakhir: true,
                onSelesai: _simpan,
                validator: validasiSemester,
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
