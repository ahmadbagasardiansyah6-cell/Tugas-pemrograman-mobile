/// Model data satu mahasiswa.
///
/// Semua field `final`: objek tidak diubah setelah dibuat. Untuk mengubah
/// data, buat objek baru dengan [copyWith].
class Mahasiswa {
  const Mahasiswa({
    required this.nim,
    required this.nama,
    required this.prodi,
    required this.email,
    required this.semester,
  });

  /// Kunci unik. Tidak boleh diubah setelah data dibuat.
  final String nim;
  final String nama;
  final String prodi;
  final String email;
  final int semester;

  /// Factory constructor: membuat objek Mahasiswa dari Map.
  /// Dipakai lagi saat membaca data dari SQLite dan JSON (REST API).
  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      nim: map['nim'] as String,
      nama: map['nama'] as String,
      prodi: map['prodi'] as String,
      email: map['email'] as String,
      // Semester bisa datang sebagai angka atau teks; ubah ke int.
      semester: int.parse(map['semester'].toString()),
    );
  }

  /// Kebalikan fromMap: mengubah objek menjadi Map.
  Map<String, dynamic> toMap() {
    return {
      'nim': nim,
      'nama': nama,
      'prodi': prodi,
      'email': email,
      'semester': semester,
    };
  }

  /// Membuat salinan dengan beberapa field diganti. NIM selalu tetap.
  Mahasiswa copyWith({
    String? nama,
    String? prodi,
    String? email,
    int? semester,
  }) {
    return Mahasiswa(
      nim: nim,
      nama: nama ?? this.nama,
      prodi: prodi ?? this.prodi,
      email: email ?? this.email,
      semester: semester ?? this.semester,
    );
  }

  @override
  String toString() => 'Mahasiswa($nim, $nama)';
}
