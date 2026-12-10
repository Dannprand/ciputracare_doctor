import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Strip kuning saat pembaruan gagal: data yang tampil adalah data terakhir.
/// Tanpa [pesan]: perangkat offline. Dengan [pesan]: server terjangkau tetapi menolak (mis. database tidak dapat diakses).
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key, required this.diperbarui, this.pesan});

  final DateTime diperbarui;
  final String? pesan;

  @override
  Widget build(BuildContext context) {
    final jam = DateFormat('HH:mm').format(diperbarui);
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        color: context.warna.amberSoft,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s2),
        child: Row(
          children: [
            Icon(
              pesan == null ? Icons.cloud_off_outlined : Icons.error_outline,
              size: AppSize.iconSm,
              color: context.warna.amber,
            ),
            const SizedBox(width: AppSpacing.s2),
            Expanded(
              child: Text(
                pesan == null ? 'Offline · data diperbarui $jam' : 'Data diperbarui $jam · $pesan',
                style: context.teks.caption.copyWith(color: context.warna.amber),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
