import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/triage_tile.dart';
import '../../data/models/pasien_igd.dart';

/// Kartu satu pasien di daftar IGD.
class PasienCard extends StatelessWidget {
  const PasienCard({super.key, required this.pasien, required this.onTap});

  final PasienIgd pasien;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = pasien;
    final warnaStatus = _warnaStatus(p.statusTone, context.warna);
    final latarStatus = _latarStatus(p.statusTone, context.warna);
    return Container(
      decoration: const BoxDecoration(borderRadius: BorderRadius.all(AppRadius.lg), boxShadow: AppShadow.card),
      child: Material(
        color: context.warna.surfaceRaised,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(AppRadius.lg),
          side: BorderSide(color: context.warna.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s4),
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
                            child: Text(
                              p.nama,
                              style: context.teks.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.s2),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s1),
                            decoration: BoxDecoration(
                              color: context.warna.surfaceSunken,
                              borderRadius: const BorderRadius.all(AppRadius.pill),
                            ),
                            child: Text(p.bed, style: context.teks.small.copyWith(fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                      Text('${p.umur} · ${p.jk} · datang ${p.datang}', style: context.teks.small),
                      const SizedBox(height: AppSpacing.s2),
                      Text(p.keluhan, style: context.teks.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: AppSpacing.s2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s1),
                              decoration: BoxDecoration(
                                color: latarStatus,
                                borderRadius: const BorderRadius.all(AppRadius.pill),
                              ),
                              child: Text(
                                p.status,
                                style: context.teks.small.copyWith(color: warnaStatus, fontWeight: FontWeight.w700),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          Icon(Icons.chevron_right_rounded, color: context.warna.inkMuted, size: AppSize.iconSm),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Kuning = menunggu / belum diisi, hijau = siap/selesai, lab = netral tebal.
  static Color _warnaStatus(StatusTone tone, AppColors c) => switch (tone) {
    StatusTone.warn || StatusTone.todo => c.amber,
    StatusTone.done => c.success,
    StatusTone.lab => c.ink,
  };

  static Color _latarStatus(StatusTone tone, AppColors c) => switch (tone) {
    StatusTone.warn || StatusTone.todo => c.amberSoft,
    StatusTone.done => c.successSoft,
    StatusTone.lab => c.surfaceSunken,
  };
}
