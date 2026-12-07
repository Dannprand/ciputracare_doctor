import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Keterangan singkat berikon dalam bentuk pil, mis. tanggal & shift di header, atau "Bed 2 · 36 tahun" di pasien.
/// Informatif saja (bukan tombol). [netral] memakai abu; default biru lembut.
class InfoPill extends StatelessWidget {
  const InfoPill({super.key, required this.teks, this.icon, this.netral = false});

  final String teks;
  final IconData? icon;
  final bool netral;

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    final latar = netral ? c.surfaceSunken : c.brandSoft;
    final isi = netral ? c.inkMuted : c.brandStrong;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3, vertical: AppSpacing.s1 + AppSpacing.s05),
      decoration: BoxDecoration(color: latar, borderRadius: const BorderRadius.all(AppRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: AppSize.iconSm, color: netral ? c.inkMuted : c.brand),
            const SizedBox(width: AppSpacing.s1 + AppSpacing.s05),
          ],
          Flexible(
            child: Text(
              teks,
              style: context.teks.caption.copyWith(color: isi, fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
