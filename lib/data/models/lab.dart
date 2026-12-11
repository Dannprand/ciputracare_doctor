import 'package:freezed_annotation/freezed_annotation.dart';

part 'lab.freezed.dart';
part 'lab.g.dart';

/// Penanda hasil lab di luar rujukan. `null` = normal.
enum LabFlag { kritis, kritisTinggi, kritisRendah, tinggi, rendah, abnormal }

/// Semua data penunjang satu pasien: lab, radiologi, lainnya.
@freezed
abstract class LabPasien with _$LabPasien {
  const factory LabPasien({
    /// Semua nilai kritis kunjungan ini (backend: array `kritis`), terbaru dulu.
    @Default(<NilaiKritis>[]) List<NilaiKritis> kritis,
    @Default(<OrderLab>[]) List<OrderLab> order,
    @Default(<HasilLab>[]) List<HasilLab> hasil,
    TrenLab? tren,
    @Default(<Penunjang>[]) List<Penunjang> radiologi,
    @Default(<Penunjang>[]) List<Penunjang> lainnya,
  }) = _LabPasien;

  factory LabPasien.fromJson(Map<String, dynamic> json) => _$LabPasienFromJson(json);
}

/// Satu nilai kritis. Bentuk sama dengan item `kritis` dari `GET /pasien/{noReg}/lab`:
/// `{item, nilai, waktu, flag, noTrx}` (mis. Kalium · "6,8 mmol/L" · "30 Okt 2026 · 07:30").
/// Medinfras tidak menyimpan status konfirmasi nilai kritis, jadi aplikasi tidak menampilkan atau menyimpan
/// status apa pun: setiap nilai kritis selalu ditampilkan menonjol.
@freezed
abstract class NilaiKritis with _$NilaiKritis {
  const factory NilaiKritis({
    required String item,
    required String nilai,
    String? waktu,
    LabFlag? flag,
    String? noTrx,
  }) = _NilaiKritis;

  factory NilaiKritis.fromJson(Map<String, dynamic> json) => _$NilaiKritisFromJson(json);
}

/// Order lab dengan 4 tahap: dipesan, sampel, diproses, selesai.
@freezed
abstract class OrderLab with _$OrderLab {
  const OrderLab._();

  const factory OrderLab({
    required String noTrx,
    required String judul,
    @Default(false) bool cito,

    /// Tahap terakhir yang sudah dilalui, 1–4.
    required int tahap,

    /// Jam tiap tahap (4 elemen), `null` bila belum.
    required List<String?> waktu,
    required String status,

    /// Nama item di [LabPasien.hasil] yang termasuk order ini.
    @Default(<String>[]) List<String> item,
    String? pengirim,
    String? pemeriksa,
    String? sampel,
  }) = _OrderLab;

  factory OrderLab.fromJson(Map<String, dynamic> json) => _$OrderLabFromJson(json);

  static const jumlahTahap = 4;

  static const namaTahap = ['Dipesan', 'Sampel diambil', 'Diproses', 'Selesai'];

  bool get selesai => tahap >= jumlahTahap;
}

@freezed
abstract class HasilLab with _$HasilLab {
  const HasilLab._();

  const factory HasilLab({
    required String item,

    /// Nilai apa adanya dari sumber (desimal koma).
    required String nilai,
    required String satuan,
    required String rujukan,
    String? sebelumnya,
    LabFlag? flag,
  }) = _HasilLab;

  factory HasilLab.fromJson(Map<String, dynamic> json) => _$HasilLabFromJson(json);

  bool get diLuarRujukan => flag != null;
}

@freezed
abstract class TrenLab with _$TrenLab {
  const factory TrenLab({
    required String item,
    required String satuan,

    /// [bawah, atas].
    required List<num> rujukan,
    @Default(<TitikTren>[]) List<TitikTren> titik,
  }) = _TrenLab;

  factory TrenLab.fromJson(Map<String, dynamic> json) => _$TrenLabFromJson(json);
}

@freezed
abstract class TitikTren with _$TitikTren {
  const factory TitikTren({required String waktu, required num nilai, String? kunjungan}) = _TitikTren;

  factory TitikTren.fromJson(Map<String, dynamic> json) => _$TitikTrenFromJson(json);
}

/// Pemeriksaan radiologi / penunjang lain.
@freezed
abstract class Penunjang with _$Penunjang {
  const factory Penunjang({required String pemeriksaan, required String status, String? dipesan, String? hasil}) =
      _Penunjang;

  factory Penunjang.fromJson(Map<String, dynamic> json) => _$PenunjangFromJson(json);
}

/// Sama dengan `status` dari `GET /lab/masuk`.
enum StatusLabMasuk { kritis, abnormal, diproses, normal }

/// Satu hasil/order lab yang baru masuk untuk pasien dokter (tab Lab).
@freezed
abstract class LabMasuk with _$LabMasuk {
  const LabMasuk._();

  const factory LabMasuk({
    required String noReg,
    required String nama,
    required String bed,
    required String jam,

    /// Daftar pemeriksaan singkat, mis. "GDS, HbA1c, Na/K/Cl, +4".
    required String pemeriksaan,
    required String ringkasan,
    required StatusLabMasuk status,
  }) = _LabMasuk;

  factory LabMasuk.fromJson(Map<String, dynamic> json) => _$LabMasukFromJson(json);

  /// Ada nilai kritis atau di luar rujukan.
  bool get perluPerhatian => status != StatusLabMasuk.diproses && status != StatusLabMasuk.normal;
}

/// Satu order lab yang dipesan dokter (`GET /lab/order-saya`, bawaan 7 hari terakhir).
@freezed
abstract class OrderSaya with _$OrderSaya {
  const factory OrderSaya({
    required String noTrx,
    required String noReg,
    required String nama,
    String? noRm,
    String? umur,

    /// Bed / ruang / unit.
    String? lokasi,
    required String jam,

    /// "YYYY-MM-DD".
    String? tanggal,
    required String pemeriksaan,
    required String ringkasan,
    required StatusLabMasuk status,

    /// Dokter boleh membuka halaman pasien (dokter kunjungan / DPJP). Bila tidak, hanya laporan order ini.
    @Default(false) bool bisaDibuka,
  }) = _OrderSaya;

  factory OrderSaya.fromJson(Map<String, dynamic> json) => _$OrderSayaFromJson(json);
}

/// Laporan satu order beserta pasiennya (`GET /lab/order/{noTrx}/laporan`).
@freezed
abstract class LaporanOrder with _$LaporanOrder {
  const factory LaporanOrder({required LaporanLab laporan, required PasienLaporan pasien}) = _LaporanOrder;

  factory LaporanOrder.fromJson(Map<String, dynamic> json) => _$LaporanOrderFromJson(json);
}

@freezed
abstract class PasienLaporan with _$PasienLaporan {
  const factory PasienLaporan({
    required String noReg,
    String? noRm,
    required String nama,
    String? umur,
    String? lokasi,
    @Default(false) bool bisaDibuka,
  }) = _PasienLaporan;

  factory PasienLaporan.fromJson(Map<String, dynamic> json) => _$PasienLaporanFromJson(json);
}

/// Laporan hasil satu order lab, semua baris pemeriksaan.
@freezed
abstract class LaporanLab with _$LaporanLab {
  const factory LaporanLab({
    String? noLab,
    required String noOrder,
    String? jamHasil,
    String? jamOrder,
    String? pemesan,
    @JsonKey(name: 'comment') String? catatan,
    @Default(<BarisLaporan>[]) List<BarisLaporan> baris,
  }) = _LaporanLab;

  factory LaporanLab.fromJson(Map<String, dynamic> json) => _$LaporanLabFromJson(json);
}

@freezed
abstract class BarisLaporan with _$BarisLaporan {
  const factory BarisLaporan({
    String? paket,
    required String pemeriksaan,
    String? hasil,
    String? satuan,
    String? rujukan,
    LabFlag? flag,
    @JsonKey(name: 'comment') String? catatan,

    /// Mis. "Analis A · 30 Okt 07:40".
    String? verifikasi,
  }) = _BarisLaporan;

  factory BarisLaporan.fromJson(Map<String, dynamic> json) => _$BarisLaporanFromJson(json);
}
