import 'package:shared_preferences/shared_preferences.dart';

/// Pengayaan: menyimpan pilihan kecil pengguna dengan shared_preferences.
///
/// Cocok untuk nilai sederhana (kunci–nilai) seperti urutan daftar atau
/// tema, bukan untuk data utama seperti daftar mahasiswa.
class Pengaturan {
  static const String _kunciUrutan = 'urutan_mahasiswa';

  Future<String> ambilUrutan() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kunciUrutan) ?? 'nama';
  }

  Future<void> simpanUrutan(String urutan) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kunciUrutan, urutan);
  }
}
