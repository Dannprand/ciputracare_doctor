import '../../data/models/pasien_igd.dart';

/// Saring dengan kata kunci lalu urutkan: triage paling gawat, lalu jam datang paling awal.
/// Belum ditriage (level 0) di paling bawah. Daftar dari backend sudah hanya pasien dokter ini.
/// Kata kunci dicocokkan ke nama, No. RM, dan No. registrasi (tanda "-" dan "/" diabaikan).
List<PasienIgd> saringPasien(List<PasienIgd> semua, {String kueri = ''}) {
  final hasil = semua.where((p) => cocokKueri(kueri, [p.nama, p.noRm, p.noReg])).toList();
  hasil.sort((a, b) {
    final t = _urutTriage(a.triage).compareTo(_urutTriage(b.triage));
    return t != 0 ? t : a.datang.compareTo(b.datang);
  });
  return hasil;
}

/// Kata kunci kosong selalu cocok; tanda "-", "/", dan spasi diabaikan.
bool cocokKueri(String kueri, Iterable<String> isi) {
  final q = _normal(kueri);
  return q.isEmpty || isi.any((s) => _normal(s).contains(q));
}

int _urutTriage(int level) => level <= 0 ? 99 : level;

String _normal(String s) => s.toLowerCase().replaceAll(RegExp(r'[-/\s]'), '');
