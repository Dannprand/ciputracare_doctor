/// Pilihan sumber data saat build:
/// `flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE_URL=https://server-perantara.rs`
/// Rute backend tidak berawalan `/api`; tambahkan `/api` di akhir hanya bila backend dipasang di subfolder itu.
/// Emulator Android ke backend lokal: `API_BASE_URL=http://10.0.2.2:5081`.
abstract final class ApiConfig {
  /// `true` (bawaan) → data contoh di assets/mock; `false` → server perantara.
  static const useMock = bool.fromEnvironment('USE_MOCK', defaultValue: true);

  /// Alamat server perantara di jaringan RS (HTTPS). Bukan alamat SQL Server Medinfras.
  static const baseUrl = String.fromEnvironment('API_BASE_URL');

  static const timeout = Duration(seconds: 15);
}

/// Alamat endpoint backend `ciputracare_backend_php` (lihat `routes/api.php` dan README backend).
/// Semua GET kecuali [masuk] (kredensial tidak boleh ada di URL).
abstract final class ApiPath {
  static const masuk = '/auth/masuk';
  static const dokterSaya = '/dokter/saya';
  static const beranda = '/beranda';
  static const pasienIgd = '/igd/pasien';
  static const labMasuk = '/lab/masuk';
  static const notifikasi = '/notifikasi';
  static const pasienSaya = '/pasien';
  static const orderLabSaya = '/lab/order-saya';
  static const operasiSaya = '/operasi/saya';
  static String operasi(int id) => '/operasi/$id';
  static String laporanOrder(String noTrx) => '/lab/order/${Uri.encodeComponent(noTrx)}/laporan';

  // No. registrasi & No. transaksi berisi "/", jadi di-encode.
  static String _p(String noReg) => '/pasien/${Uri.encodeComponent(noReg)}';
  static String header(String noReg) => '${_p(noReg)}/header';
  static String kajianAwal(String noReg) => '${_p(noReg)}/kajian-awal';
  static String cppt(String noReg) => '${_p(noReg)}/cppt';
  static String disposisi(String noReg) => '${_p(noReg)}/disposisi';
  static String pulang(String noReg) => '${_p(noReg)}/pulang';
  static String lab(String noReg) => '${_p(noReg)}/lab';
  static String labTren(String noReg) => '${_p(noReg)}/lab/tren';
  static String labPdf(String noReg, String noTrx) => '${_p(noReg)}/lab/order/${Uri.encodeComponent(noTrx)}/pdf';
}
