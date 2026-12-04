String formatSalam(String nama) {
  if (nama.isEmpty) {
    throw ArgumentError.value(nama, 'nama', 'Nama tidak boleh kosong.');
  }
  return 'Halo, $nama';
}
