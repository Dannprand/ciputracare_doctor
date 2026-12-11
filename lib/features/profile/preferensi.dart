import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';

/// Preferensi notifikasi (lokal di perangkat).
typedef Preferensi = ({bool notifLab, bool notifPasienBaru});

final preferensiProvider = NotifierProvider<PreferensiController, Preferensi>(PreferensiController.new);

class PreferensiController extends Notifier<Preferensi> {
  static const _kLab = 'pref_notif_lab';
  static const _kPasienBaru = 'pref_notif_pasien_baru';

  @override
  Preferensi build() {
    _muat();
    return (notifLab: true, notifPasienBaru: true);
  }

  Future<void> _muat() async {
    final store = ref.read(keyValueStoreProvider);
    final lab = await store.read(_kLab);
    final baru = await store.read(_kPasienBaru);
    state = (notifLab: lab != '0', notifPasienBaru: baru != '0');
  }

  Future<void> aturNotifLab(bool aktif) async {
    state = (notifLab: aktif, notifPasienBaru: state.notifPasienBaru);
    await ref.read(keyValueStoreProvider).write(_kLab, aktif ? '1' : '0');
  }

  Future<void> aturNotifPasienBaru(bool aktif) async {
    state = (notifLab: state.notifLab, notifPasienBaru: aktif);
    await ref.read(keyValueStoreProvider).write(_kPasienBaru, aktif ? '1' : '0');
  }
}

/// Izin screenshot untuk bahan mockup. Hanya berlaku pada data dummy (mode mock);
/// dengan data server, FLAG_SECURE selalu menyala.
final izinScreenshotProvider = NotifierProvider<IzinScreenshotController, bool>(IzinScreenshotController.new);

class IzinScreenshotController extends Notifier<bool> {
  static const _kunci = 'pref_izin_screenshot';

  @override
  bool build() {
    _muat();
    return false;
  }

  Future<void> _muat() async {
    state = await ref.read(keyValueStoreProvider).read(_kunci) == '1';
  }

  Future<void> atur(bool izin) async {
    state = izin;
    await ref.read(keyValueStoreProvider).write(_kunci, izin ? '1' : '0');
  }
}

/// Perangkat punya biometrik yang bisa dipakai.
final biometrikTersediaProvider = FutureProvider<bool>((ref) => ref.watch(biometrikServiceProvider).tersedia());

/// Tampilan terang secara bawaan, dengan pilihan gelap yang disimpan di perangkat.
final temaProvider = NotifierProvider<TemaController, ThemeMode>(TemaController.new);

class TemaController extends Notifier<ThemeMode> {
  static const _kunci = 'pref_tema';

  @override
  ThemeMode build() {
    _muat();
    return ThemeMode.light;
  }

  Future<void> _muat() async {
    final nilai = await ref.read(keyValueStoreProvider).read(_kunci);
    state = nilai == ThemeMode.dark.name ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> atur(ThemeMode mode) async {
    final pilihan = mode == ThemeMode.dark ? ThemeMode.dark : ThemeMode.light;
    state = pilihan;
    await ref.read(keyValueStoreProvider).write(_kunci, pilihan.name);
  }
}
