import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Kartu hero: isian warna merek, radius `xl`, satu per layar. Dipakai Beranda, daftar IGD, dan header pasien.
class HeroSurface extends StatelessWidget {
  const HeroSurface({super.key, required this.child, this.onTap, this.padding = const EdgeInsets.all(AppSpacing.s5)});

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final isi = Padding(padding: padding, child: child);
    return Material(
      color: context.warna.brand,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(AppRadius.xl)),
      child: onTap == null ? isi : InkWell(onTap: onTap, child: isi),
    );
  }
}

/// Hero berisi satu angka utama, keterangan, dan garis proporsi. Chevron hanya bila bisa diketuk.
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    required this.ikon,
    required this.label,
    required this.angka,
    required this.keterangan,
    required this.progres,
    this.onTap,
  });

  final IconData ikon;
  final String label;
  final String angka;
  final String keterangan;
  final double progres;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return Semantics(
      button: onTap != null,
      child: HeroSurface(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(ikon, color: warna.onBrand, size: AppSize.icon),
                const SizedBox(width: AppSpacing.s2),
                Expanded(
                  child: Text(label, style: context.teks.bodyStrong.copyWith(color: warna.onBrand)),
                ),
                if (onTap != null) Icon(Icons.chevron_right_rounded, color: warna.onBrand, size: AppSize.icon),
              ],
            ),
            const SizedBox(height: AppSpacing.s3),
            Text(angka, style: context.teks.hero.copyWith(color: warna.onBrand)),
            Text(keterangan, style: context.teks.caption.copyWith(color: warna.onBrand)),
            const SizedBox(height: AppSpacing.s4),
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: progres,
                minHeight: AppSize.progress,
                color: warna.onBrand,
                backgroundColor: warna.onBrand.withValues(alpha: 0.25),
                borderRadius: const BorderRadius.all(AppRadius.pill),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
