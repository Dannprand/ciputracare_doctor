import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Navigasi antar-halaman dalam satu layar (mis. tab di Detail Pasien): segmen netral,
/// penanda geser mengikuti jari/ketukan. Memakai [DefaultTabController] terdekat, jadi
/// sinkron dengan `TabBarView`. Bila label tidak muat dibagi rata, segmen bisa digeser (label tidak dipotong).
class PillTabBar extends StatelessWidget {
  const PillTabBar({super.key, required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s1),
      // Console: satu panel bergaris 1px; segmen terpilih di tint merek dengan garis navy, label navy.
      decoration: BoxDecoration(
        color: warna.surfaceRaised,
        borderRadius: const BorderRadius.all(AppRadius.md),
        border: Border.all(color: warna.line, width: AppSize.strokeThin),
      ),
      child: LayoutBuilder(
        builder: (context, batas) {
          final longgar = !_muatRata(context, batas.maxWidth);
          return TabBar(
            isScrollable: longgar,
            tabAlignment: longgar ? TabAlignment.start : TabAlignment.fill,
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
              color: warna.brandSoft,
              borderRadius: const BorderRadius.all(AppRadius.sm),
              border: Border.all(color: warna.brand, width: AppSize.strokeThin),
            ),
            splashBorderRadius: const BorderRadius.all(AppRadius.sm),
            overlayColor: WidgetStatePropertyAll(warna.surfaceSunken),
            labelColor: warna.brand,
            unselectedLabelColor: warna.inkMuted,
            labelStyle: context.teks.bodyStrong,
            unselectedLabelStyle: context.teks.bodyStrong,
            labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2),
            padding: EdgeInsets.zero,
            tabs: [for (final l in labels) Tab(height: AppSize.segmen, child: Text(l, maxLines: 1, softWrap: false))],
          );
        },
      ),
    );
  }

  /// Apakah label terpanjang muat di satu bagian rata.
  bool _muatRata(BuildContext context, double lebar) {
    var terlebar = 0.0;
    for (final l in labels) {
      final pelukis = TextPainter(
        text: TextSpan(text: l, style: context.teks.bodyStrong),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
      )..layout();
      if (pelukis.width > terlebar) terlebar = pelukis.width;
      pelukis.dispose();
    }
    return terlebar + AppSpacing.s2 * 2 <= lebar / labels.length;
  }
}
