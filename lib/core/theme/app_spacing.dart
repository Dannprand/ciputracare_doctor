import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();
  static const s05 = 2.0;
  static const s1 = 4.0;
  static const s2 = 8.0;
  static const s3 = 12.0;
  static const s4 = 16.0; // gutter layar & padding kartu
  static const s5 = 20.0;
  static const s6 = 24.0; // antar bagian
  static const s8 = 32.0;
  static const minTouch = 44.0;
}

/// Ukuran ikon & elemen kecil.
class AppSize {
  AppSize._();
  static const dot = 8.0; // titik status
  static const iconSm = 16.0; // ikon di chip
  static const icon = 24.0;
  static const iconLg = 40.0; // ikon EmptyState
  static const badge = 18.0; // badge jumlah notifikasi
  static const logo = 32.0; // logo di PageHeader
  static const stroke = 2.0; // garis fokus, garis grafik, tepi kartu penting
  static const strokeThin = 1.0; // garis bantu grafik
  static const strokeEmphasis = 1.5; // tepi kartu kritis
  static const chartDot = 5.0; // jari-jari titik grafik (diameter ≥ 8)
  static const button = 52.0; // tinggi tombol utama
  static const logoLogin = 140.0; // tinggi logo lengkap di layar masuk
  static const accentShort = 40.0; // garis emas pendek di bawah logo
  static const pinDot = 14.0;
  static const pinKeyWidth = 64.0;
  static const pinKeyHeight = 64.0; // tombol angka bulat
  static const tabBar = 64.0; // tinggi tab bar bawah
  static const tabIcon = 22.0; // ikon di tab bar
  static const tabBubble = 36.0; // lingkaran ikon tab aktif
  static const iconTile = 36.0; // kotak ikon di kartu ringkasan / baris perhatian
  static const iconTileGlyph = 20.0; // ikon di dalam iconTile
  static const avatar = 40.0; // inisial di daftar
  static const avatarLg = 88.0; // inisial dokter di kartu profil
  static const progress = 4.0; // tinggi garis progres / tahap
  static const pressScale = 0.985; // skala kartu saat ditekan
  static const triageTile = 56.0; // lebar kotak level triage
  static const segmen = 40.0; // tinggi satu segmen di PillTabBar
}

/// Console: panel bergaris tipis bersudut 10, kontrol 6, chip 4. Tidak ada bentuk pil.
class AppRadius {
  AppRadius._();
  static const sm = Radius.circular(4); // chip, tag, badge
  static const md = Radius.circular(6); // input, tombol, segmen, tile vital
  static const lg = Radius.circular(10); // panel dan kartu
  static const xl = Radius.circular(10); // panel bacaan utama (sama dengan panel: satu permukaan)
  static const pill = Radius.circular(6); // nama lama; kontrol kecil kini bersudut 6
}
