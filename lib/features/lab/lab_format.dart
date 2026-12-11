import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/value_text.dart';
import '../../data/models/lab.dart';

ValueStatus statusDariFlag(LabFlag? flag) => switch (flag) {
  LabFlag.kritis || LabFlag.kritisTinggi || LabFlag.kritisRendah => ValueStatus.kritis,
  LabFlag.abnormal => ValueStatus.abnormal,
  LabFlag.tinggi => ValueStatus.tinggi,
  LabFlag.rendah => ValueStatus.rendah,
  null => ValueStatus.normal,
};

/// Hasil diurutkan: kritis dulu, lalu di luar rujukan, lalu normal (urutan asli dipertahankan).
List<HasilLab> urutHasil(Iterable<HasilLab> hasil) => _urutFlag(hasil, (h) => h.flag);

/// Baris laporan, urutan sama dengan [urutHasil].
List<BarisLaporan> urutBaris(Iterable<BarisLaporan> baris) => _urutFlag(baris, (b) => b.flag);

List<T> _urutFlag<T>(Iterable<T> isi, LabFlag? Function(T) flag) {
  int bobot(T x) => switch (flag(x)) {
    LabFlag.kritis || LabFlag.kritisTinggi || LabFlag.kritisRendah => 0,
    LabFlag.tinggi || LabFlag.rendah || LabFlag.abnormal => 1,
    null => 2,
  };
  final list = isi.indexed.toList()
    ..sort((a, b) {
      final c = bobot(a.$2).compareTo(bobot(b.$2));
      return c != 0 ? c : a.$1.compareTo(b.$1);
    });
  return [for (final (_, x) in list) x];
}

/// Warna teks status order: belum selesai kuning; selesai dengan temuan merah; selesai normal hijau.
Color warnaStatusOrder(OrderLab o, AppColors c) {
  if (!o.selesai) return c.amber;
  final s = o.status.toLowerCase();
  return s.contains('kritis') || s.contains('luar rujukan') ? c.danger : c.success;
}

/// "Dipesan 08:50 · berikutnya: sampel diambil" / "Selesai 08:31".
String keteranganTahap(OrderLab o) {
  final i = (o.tahap - 1).clamp(0, OrderLab.jumlahTahap - 1);
  final jam = o.waktu.length > i ? o.waktu[i] : null;
  final sekarang = [OrderLab.namaTahap[i], ?jam].join(' ');
  if (o.selesai) return sekarang;
  return '$sekarang · berikutnya: ${OrderLab.namaTahap[i + 1].toLowerCase()}';
}
