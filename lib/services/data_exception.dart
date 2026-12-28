/// Galat operasi data yang ramah pengguna.
///
/// Repository mengubah galat teknis dari database (DatabaseException)
/// menjadi pesan yang bisa langsung ditampilkan di SnackBar.
class DataException implements Exception {
  const DataException(this.pesan);

  final String pesan;

  @override
  String toString() => pesan;
}
