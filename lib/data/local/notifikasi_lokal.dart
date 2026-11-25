import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Jenis notifikasi sistem. Teks selalu umum: **tanpa nama pasien atau diagnosis** (aman di lock screen).
enum PeringatanLokal {
  labKritis('Hasil lab kritis', 'Ada hasil lab kritis baru. Buka aplikasi untuk melihat.'),
  labDiLuarRujukan('Hasil lab', 'Ada hasil lab di luar rujukan. Buka aplikasi untuk melihat.'),
  pasienBaru('Pasien IGD baru', 'Ada pasien IGD baru untuk Anda.');

  const PeringatanLokal(this.judul, this.isi);

  final String judul;
  final String isi;
}

/// Notifikasi sistem dari dalam aplikasi (bukan push). Hanya muncul saat aplikasi berjalan.
abstract interface class NotifikasiLokal {
  /// Inisialisasi + minta izin notifikasi (Android 13+ / iOS). Aman dipanggil berulang.
  Future<void> siapkan();

  Future<void> tampilkan(PeringatanLokal p);

  /// Saat keluar: hapus notifikasi yang masih tampil.
  Future<void> hapusSemua();

  /// Notifikasi sistem diketuk saat aplikasi berjalan.
  Stream<void> get diketuk;

  /// Aplikasi dibuka dengan mengetuk notifikasi. `true` hanya sekali per proses.
  Future<bool> dibukaDariNotifikasi();
}

class NotifikasiLokalPlugin implements NotifikasiLokal {
  final _plugin = FlutterLocalNotificationsPlugin();
  final _diketuk = StreamController<void>.broadcast();
  Future<void>? _siap;
  bool _tersedia = false;
  bool _peluncuranDipakai = false;

  /// Ikon kecil satu warna (Android menampilkannya sebagai siluet).
  static const _ikon = 'ic_stat_notifikasi';

  static const _android = AndroidNotificationDetails(
    'peringatan_klinis',
    'Peringatan klinis',
    channelDescription: 'Hasil lab kritis / di luar rujukan dan pasien IGD baru',
    icon: _ikon,
    importance: Importance.high,
    priority: Priority.high,
    // Isi disembunyikan di lock screen; yang tampil hanya versi publik ini.
    visibility: NotificationVisibility.private,
    category: AndroidNotificationCategory.message,
  );

  static const _detail = NotificationDetails(
    android: _android,
    iOS: DarwinNotificationDetails(interruptionLevel: InterruptionLevel.timeSensitive),
  );

  @override
  Future<void> siapkan() => _siap ??= _init();

  Future<void> _init() async {
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings(_ikon),
          iOS: DarwinInitializationSettings(),
        ),
        onDidReceiveNotificationResponse: (_) => _diketuk.add(null),
      );
      await _plugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
      _tersedia = true;
    } catch (e) {
      // Test / platform tanpa implementasi plugin. Notifikasi bukan alasan untuk menutup aplikasi.
      debugPrint('Notifikasi lokal tidak tersedia: $e');
    }
  }

  @override
  Future<void> tampilkan(PeringatanLokal p) async {
    await siapkan();
    if (!_tersedia) return;
    try {
      // Satu notifikasi per jenis: yang baru menggantikan yang lama.
      await _plugin.show(id: p.index, title: p.judul, body: p.isi, notificationDetails: _detail);
    } on PlatformException catch (e) {
      debugPrint('Gagal menampilkan notifikasi: $e');
    }
  }

  @override
  Stream<void> get diketuk => _diketuk.stream;

  @override
  Future<bool> dibukaDariNotifikasi() async {
    await siapkan();
    if (!_tersedia || _peluncuranDipakai) return false;
    _peluncuranDipakai = true;
    try {
      final detail = await _plugin.getNotificationAppLaunchDetails();
      return detail?.didNotificationLaunchApp ?? false;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<void> hapusSemua() async {
    if (!_tersedia) return;
    try {
      await _plugin.cancelAll();
    } on PlatformException {
      // Abaikan.
    }
  }
}
