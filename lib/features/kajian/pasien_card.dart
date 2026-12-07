import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/pasien_igd.dart';

/// Kartu satu pasien di daftar IGD.
class PasienCard extends StatelessWidget {
  const PasienCard({super.key, required this.pasien, required this.onTap});

  final PasienIgd pasien;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = pasien;
    return SurfaceCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TriageTile(level: p.triage),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(p.nama, style: context.teks.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(width: AppSpacing.s2),
                    InfoPill(teks: p.bed, netral: true),
                  ],
                ),
                const SizedBox(height: AppSpacing.s05),
                Text('${p.umur} · ${p.jk} · datang ${p.datang}', style: context.teks.small),
                const SizedBox(height: AppSpacing.s2),
                Text(p.keluhan, style: context.teks.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: AppSpacing.s3),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(child: StatusChip(p.status, tone: _nada(p.statusTone))),
                    Icon(Icons.chevron_right_rounded, color: context.warna.inkMuted, size: AppSize.icon),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Kuning = menunggu / belum diisi, hijau = siap/selesai, lab = netral.
  static ChipTone _nada(StatusTone tone) => switch (tone) {
    StatusTone.warn || StatusTone.todo => ChipTone.warn,
    StatusTone.done => ChipTone.success,
    StatusTone.lab => ChipTone.neutral,
  };
}
