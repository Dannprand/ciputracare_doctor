import 'package:flutter/material.dart';

/// Satu bahasa gerak untuk seluruh aplikasi: durasi & kurva dipakai bersama agar perpindahan terasa seragam.
/// Semua gerak menghormati pengaturan "kurangi gerak" perangkat lewat [AppMotion.kurangiGerak].
abstract final class AppMotion {
  /// Umpan balik saat disentuh: harus terasa langsung.
  static const tekan = Duration(milliseconds: 100);

  /// Pindah tab, perubahan kecil.
  static const cepat = Duration(milliseconds: 180);

  /// Masuk ke halaman lain.
  static const halaman = Duration(milliseconds: 320);

  /// Keluar dari halaman (lebih singkat dari masuk).
  static const halamanKeluar = Duration(milliseconds: 240);

  /// Kurva masuk: cepat di awal, mendarat lembut.
  static const masuk = Curves.easeOutCubic;

  /// Kurva keluar.
  static const keluar = Curves.easeInCubic;

  /// Jarak geser halaman rincian (px logis).
  static const geserHalaman = 24.0;

  /// `true` bila pengguna meminta animasi dikurangi/dimatikan.
  static bool kurangiGerak(BuildContext context) => MediaQuery.disableAnimationsOf(context);
}
