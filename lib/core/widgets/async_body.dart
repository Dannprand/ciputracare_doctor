import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/repository_exception.dart';
import 'empty_state.dart';
import 'offline_banner.dart';

/// Isi halaman dari data async:
/// - memuat pertama kali → spinner;
/// - gagal tanpa data → [keadaanGalat] sesuai jenis galat (+ "Coba lagi" bila berguna);
/// - gagal saat sudah ada data (mis. offline ketika refresh) → data terakhir tetap tampil + [OfflineBanner]
///   (berisi pesan server bila server menolak, bukan "Offline").
/// [builder] menerima jam data terakhir berhasil dimuat (untuk label "diperbarui HH:mm").
class AsyncBody<T> extends StatefulWidget {
  const AsyncBody({
    super.key,
    required this.value,
    required this.builder,
    required this.judulGalat,
    required this.onRetry,
  });

  final AsyncValue<T> value;
  final Widget Function(T data, DateTime diperbarui) builder;
  final String judulGalat;
  final VoidCallback onRetry;

  @override
  State<AsyncBody<T>> createState() => _AsyncBodyState<T>();
}

class _AsyncBodyState<T> extends State<AsyncBody<T>> {
  Object? _data = _kosong;
  late DateTime _diperbarui = DateTime.now();

  static const _kosong = Object();

  @override
  Widget build(BuildContext context) {
    final v = widget.value;
    if (v.hasValue && !v.isLoading && !v.hasError && !identical(v.value, _data)) {
      _data = v.value;
      _diperbarui = DateTime.now();
    }

    if (v.hasValue) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (v.hasError) OfflineBanner(diperbarui: _diperbarui, pesan: pesanGalatServer(v.error)),
          Expanded(child: widget.builder(v.value as T, _diperbarui)),
        ],
      );
    }
    if (v.hasError) return keadaanGalat(v.error, judul: widget.judulGalat, onRetry: widget.onRetry);
    return const Center(child: CircularProgressIndicator());
  }
}

/// Pesan dari server bila galat berasal dari jawaban server; `null` untuk galat koneksi.
String? pesanGalatServer(Object? error) => switch (error) {
  AksesDitolak(:final pesan) || DataTidakDitemukan(:final pesan) || GalatServer(:final pesan) => pesan,
  _ => null,
};

/// [EmptyState] untuk galat tanpa data, sesuai jenisnya:
/// akses ditolak (tanpa "Coba lagi", karena hasilnya tidak berubah), data tidak ditemukan, galat server, atau koneksi.
EmptyState keadaanGalat(Object? error, {required String judul, VoidCallback? onRetry}) => switch (error) {
  AksesDitolak(:final pesan) => EmptyState(icon: Icons.lock_outline, title: 'Akses ditolak', message: pesan),
  DataTidakDitemukan(:final pesan) => EmptyState(icon: Icons.search_off, title: judul, message: pesan, onRetry: onRetry),
  GalatServer(:final pesan) => EmptyState(icon: Icons.error_outline, title: judul, message: pesan, onRetry: onRetry),
  _ => EmptyState(
    icon: Icons.cloud_off_outlined,
    title: judul,
    message: 'Periksa koneksi lalu coba lagi.',
    onRetry: onRetry,
  ),
};
