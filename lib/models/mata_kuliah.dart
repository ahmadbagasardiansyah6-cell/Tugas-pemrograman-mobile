/// Model data satu mata kuliah.
class MataKuliah {
  const MataKuliah({
    required this.kode,
    required this.nama,
    required this.sks,
    required this.dosen,
    required this.semester,
  });

  /// Kunci unik, mis. SIF65005. Tidak boleh diubah setelah dibuat.
  final String kode;
  final String nama;
  final int sks;
  final String dosen;

  /// Semester mata kuliah ditawarkan (bilangan bulat).
  final int semester;

  factory MataKuliah.fromMap(Map<String, dynamic> map) {
    return MataKuliah(
      kode: map['kode'] as String,
      nama: map['nama'] as String,
      sks: int.parse(map['sks'].toString()),
      dosen: map['dosen'] as String,
      semester: int.parse(map['semester'].toString()),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'kode': kode,
      'nama': nama,
      'sks': sks,
      'dosen': dosen,
      'semester': semester,
    };
  }

  MataKuliah copyWith({String? nama, int? sks, String? dosen, int? semester}) {
    return MataKuliah(
      kode: kode,
      nama: nama ?? this.nama,
      sks: sks ?? this.sks,
      dosen: dosen ?? this.dosen,
      semester: semester ?? this.semester,
    );
  }

  @override
  String toString() => 'MataKuliah($kode, $nama)';
}
