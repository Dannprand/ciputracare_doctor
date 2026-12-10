/// Data yang diminta tidak ada di sumber (mis. No. registrasi tidak dikenal). HTTP 404.
class DataTidakDitemukan implements Exception {
  const DataTidakDitemukan(this.pesan);

  final String pesan;

  @override
  String toString() => 'DataTidakDitemukan: $pesan';
}

/// Dokter tidak berhak membuka data ini, mis. bukan dokter kunjungan / DPJP pasien. HTTP 403.
/// Memuat ulang tidak akan mengubah hasilnya.
class AksesDitolak implements Exception {
  const AksesDitolak(this.pesan);

  final String pesan;

  @override
  String toString() => 'AksesDitolak: $pesan';
}

/// Server terjangkau tetapi menolak atau gagal memproses permintaan (HTTP 400 atau 5xx, mis. database
/// Medinfras tidak dapat diakses). Bukan masalah koneksi perangkat.
class GalatServer implements Exception {
  const GalatServer(this.pesan);

  final String pesan;

  @override
  String toString() => 'GalatServer: $pesan';
}
