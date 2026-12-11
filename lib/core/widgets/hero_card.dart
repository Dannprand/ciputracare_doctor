import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Panel bacaan utama (Console): permukaan putih bergaris tipis, tanpa isian warna.
/// Yang membuatnya menonjol adalah angka besar berhuruf data, bukan blok warna. Satu per layar.
class HeroSurface extends StatelessWidget {
  const HeroSurface({super.key, required this.child, this.onTap, this.padding = const EdgeInsets.all(AppSpacing.s5)});

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final w = context.warna;
    final isi = Padding(padding: padding, child: child);
    return Material(
      color: w.surfaceRaised,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(AppRadius.xl),
        side: BorderSide(color: w.line, width: AppSize.strokeThin),
      ),
      child: onTap == null ? isi : InkWell(onTap: onTap, child: isi),
    );
  }
}

/// Bacaan: label, satu angka besar, keterangan, dan garis proporsi tipis bila ada pembandingnya
/// ([progres] `null` = tanpa garis). Chevron hanya bila bisa diketuk.
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    required this.ikon,
    required this.label,
    required this.angka,
    required this.keterangan,
    this.progres,
    this.onTap,
  });

  final IconData ikon;
  final String label;
  final String angka;
  final String keterangan;
  final double? progres;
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
                Icon(ikon, color: warna.inkMuted, size: AppSize.iconSm),
                const SizedBox(width: AppSpacing.s2),
                Expanded(child: Text(label, style: context.teks.caption)),
                if (onTap != null) Icon(Icons.chevron_right_rounded, color: warna.brand, size: AppSize.icon),
              ],
            ),
            const SizedBox(height: AppSpacing.s2),
            Text(angka, style: context.teks.hero),
            Text(keterangan, style: context.teks.caption),
            if (progres case final p?) ...[
              const SizedBox(height: AppSpacing.s4),
              ExcludeSemantics(
                child: LinearProgressIndicator(
                  value: p,
                  minHeight: AppSize.progress,
                  color: warna.brand,
                  backgroundColor: warna.surfaceSunken,
                  borderRadius: const BorderRadius.all(AppRadius.sm),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
