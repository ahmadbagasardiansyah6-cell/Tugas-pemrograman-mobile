// Aturan validasi form (fungsi biasa, mudah diuji).
// Kembalikan String = pesan galat; null = valid.

String? validasiWajib(String? nilai, String namaKolom) {
  final teks = nilai?.trim() ?? '';
  if (teks.isEmpty) return '$namaKolom wajib diisi';
  return null;
}

String? validasiNama(String? nilai) {
  final pesan = validasiWajib(nilai, 'Nama');
  if (pesan != null) return pesan;
  if (nilai!.trim().length < 3) return 'Nama minimal 3 huruf';
  return null;
}

String? validasiNim(String? nilai) {
  final pesan = validasiWajib(nilai, 'NIM');
  if (pesan != null) return pesan;
  final teks = nilai!.trim();
  if (!RegExp(r'^[0-9]+$').hasMatch(teks)) {
    return 'NIM hanya boleh berisi angka';
  }
  // Panjang minimal hanya contoh; sesuaikan dengan format NIM kampus.
  if (teks.length < 7) return 'NIM minimal 7 digit';
  return null;
}

String? validasiNimUnik(String? nilai, List<String> nimTerdaftar) {
  final pesan = validasiNim(nilai);
  if (pesan != null) return pesan;
  if (nimTerdaftar.contains(nilai!.trim())) return 'NIM sudah terdaftar';
  return null;
}

String? validasiEmail(String? nilai) {
  final pesan = validasiWajib(nilai, 'Email');
  if (pesan != null) return pesan;
  final polaEmail = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  if (!polaEmail.hasMatch(nilai!.trim())) {
    return 'Format email tidak valid (contoh: nama@kampus.ac.id)';
  }
  return null;
}

String? validasiSemester(String? nilai) {
  final pesan = validasiWajib(nilai, 'Semester');
  if (pesan != null) return pesan;
  final angka = int.tryParse(nilai!.trim());
  if (angka == null) return 'Semester harus berupa angka';
  // Batas 14 hanya contoh; sesuaikan dengan peraturan akademik.
  if (angka < 1 || angka > 14) return 'Semester harus antara 1 dan 14';
  return null;
}

/// Kode mata kuliah: 3 huruf kapital + 5 angka, mis. SIF65005.
/// Format ini contoh; sesuaikan dengan pola kode di kampus.
String? validasiKodeMk(String? nilai) {
  final pesan = validasiWajib(nilai, 'Kode');
  if (pesan != null) return pesan;
  if (!RegExp(r'^[A-Z]{3}[0-9]{5}$').hasMatch(nilai!.trim())) {
    return 'Format kode: 3 huruf kapital + 5 angka (contoh: SIF65005)';
  }
  return null;
}

String? validasiKodeMkUnik(String? nilai, List<String> kodeTerdaftar) {
  final pesan = validasiKodeMk(nilai);
  if (pesan != null) return pesan;
  if (kodeTerdaftar.contains(nilai!.trim())) return 'Kode sudah terdaftar';
  return null;
}

String? validasiSks(String? nilai) {
  final pesan = validasiWajib(nilai, 'SKS');
  if (pesan != null) return pesan;
  final angka = int.tryParse(nilai!.trim());
  if (angka == null || angka < 1 || angka > 6) {
    return 'SKS harus angka 1 sampai 6';
  }
  return null;
}
