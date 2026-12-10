import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Skala huruf. Jangan pakai ukuran lain. Label bagian = [section] (huruf biasa, bukan KAPITAL).
/// Di widget: `context.teks.caption` (warna mengikuti mode terang/gelap).
class AppText {
  /// Keluarga huruf bawaan aplikasi (dibundel di assets/fonts, tanpa unduhan saat jalan).
  static const keluargaSans = 'HostGrotesk';
  static const keluargaMono = 'AtkinsonHyperlegibleMono';

  AppText._(AppColors c)
    // Console: judul Host Grotesk 500 yang tenang; angka utama memakai huruf data (yang diukur).
    : display = _sans(24, 28, FontWeight.w500, c.ink, ls: -0.72),
      hero = TextStyle(
        fontFamily: keluargaMono,
        fontSize: 40,
        height: 44 / 40,
        fontWeight: FontWeight.w400,
        fontVariations: const [FontVariation.weight(400)],
        fontFeatures: const [FontFeature.tabularFigures()],
        color: c.ink,
        letterSpacing: -1.6,
      ),
      titleLg = TextStyle(
        fontFamily: keluargaMono,
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w500,
        fontVariations: const [FontVariation.weight(500)],
        fontFeatures: const [FontFeature.tabularFigures()],
        color: c.ink,
        letterSpacing: -0.66,
      ),
      title = _sans(15, 21, FontWeight.w600, c.ink),
      section = _sans(13, 18, FontWeight.w600, c.ink),
      body = _sans(13, 18, FontWeight.w400, c.ink),
      bodyStrong = _sans(13, 18, FontWeight.w600, c.ink),
      caption = _sans(12, 16, FontWeight.w500, c.inkMuted),
      small = _sans(12, 16, FontWeight.w500, c.inkMuted),
      vital = _sans(15, 21, FontWeight.w700, c.ink),
      data = TextStyle(
        fontFamily: keluargaMono,
        fontSize: 12.6,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
        fontVariations: [FontVariation.weight(500)],
        color: c.ink,
      );

  static final terang = AppText._(AppColors.terang);
  static final gelap = AppText._(AppColors.gelap);

  static AppText dari(AppColors c) =>
      identical(c, AppColors.gelap) ? gelap : (identical(c, AppColors.terang) ? terang : AppText._(c));

  static TextStyle _sans(double size, double height, FontWeight w, Color color, {double ls = 0}) => TextStyle(
    fontFamily: keluargaSans,
    fontSize: size,
    height: height / size,
    fontWeight: w,
    // HostGrotesk variabel: sumbu bobot diatur eksplisit agar w400/w600/w700 benar-benar berbeda.
    fontVariations: [FontVariation.weight(w.value.toDouble())],
    color: color,
    letterSpacing: ls,
  );

  /// Sapaan beranda.
  final TextStyle display;

  /// Angka utama di kartu hero (satu per layar).
  final TextStyle hero;

  /// Judul halaman di header biru.
  final TextStyle titleLg;

  /// Nama pasien, judul app bar.
  final TextStyle title;

  /// Judul bagian.
  final TextStyle section;
  final TextStyle body;
  final TextStyle bodyStrong;
  final TextStyle caption;

  /// Ukuran minimum.
  final TextStyle small;
  final TextStyle vital;

  /// No. RM, No. registrasi, kode ICD.
  final TextStyle data;
}

extension AppTextContext on BuildContext {
  /// Skala huruf dengan warna mode aktif.
  AppText get teks => AppText.dari(warna);
}
