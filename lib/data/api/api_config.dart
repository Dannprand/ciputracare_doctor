/// Pilihan sumber data saat build:
/// `flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE_URL=https://server-perantara.rs/api`
abstract final class ApiConfig {
  /// `true` (bawaan) → data contoh di assets/mock; `false` → server perantara.
  static const useMock = bool.fromEnvironment('USE_MOCK', defaultValue: true);

  /// Alamat server perantara di jaringan RS (HTTPS). Bukan alamat SQL Server Medinfras.
  static const baseUrl = String.fromEnvironment('API_BASE_URL');

  static const timeout = Duration(seconds: 15);
}

/// Alamat endpoint server perantara. **Masih perkiraan** — sesuaikan setelah server perantara dibuat.
/// Semua GET kecuali [masuk] (kredensial tidak boleh ada di URL).
abstract final class ApiPath {
  static const masuk = '/auth/masuk';
  static const dokterSaya = '/dokter/saya';
  static const beranda = '/beranda';
  static const pasienIgd = '/igd/pasien';
  static const serahTerima = '/igd/serah-terima';
  static const labMasuk = '/lab/masuk';
  static const notifikasi = '/notifikasi';

  // No. registrasi & No. transaksi berisi "/", jadi di-encode.
  static String _p(String noReg) => '/pasien/${Uri.encodeComponent(noReg)}';
  static String header(String noReg) => '${_p(noReg)}/header';
  static String kajianAwal(String noReg) => '${_p(noReg)}/kajian-awal';
  static String cppt(String noReg) => '${_p(noReg)}/cppt';
  static String disposisi(String noReg) => '${_p(noReg)}/disposisi';
  static String lab(String noReg) => '${_p(noReg)}/lab';
  static String labTren(String noReg) => '${_p(noReg)}/lab/tren';
  static String labPdf(String noReg, String noTrx) => '${_p(noReg)}/lab/order/${Uri.encodeComponent(noTrx)}/pdf';
}
