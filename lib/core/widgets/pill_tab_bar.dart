import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Navigasi antar-halaman dalam satu layar (mis. tab di Detail Pasien): segmen pil netral,
/// penanda geser mengikuti jari/ketukan. Memakai [DefaultTabController] terdekat, jadi
/// sinkron dengan `TabBarView`. Pada huruf sangat besar, segmen bisa digeser agar label tidak terpotong.
class PillTabBar extends StatelessWidget {
  const PillTabBar({super.key, required this.labels});

  final List<String> labels;

  /// Di atas skala ini segmen tidak lagi dibagi rata.
  static const _skalaLonggar = 1.15;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    final longgar = MediaQuery.textScalerOf(context).scale(1) > _skalaLonggar;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s1),
      decoration: BoxDecoration(color: warna.surfaceSunken, borderRadius: const BorderRadius.all(AppRadius.pill)),
      child: TabBar(
        isScrollable: longgar,
        tabAlignment: longgar ? TabAlignment.start : TabAlignment.fill,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: warna.surfaceRaised,
          borderRadius: const BorderRadius.all(AppRadius.pill),
          border: Border.all(color: warna.line),
        ),
        splashBorderRadius: const BorderRadius.all(AppRadius.pill),
        overlayColor: WidgetStatePropertyAll(warna.brandSoft),
        labelColor: warna.ink,
        unselectedLabelColor: warna.inkMuted,
        labelStyle: context.teks.bodyStrong,
        unselectedLabelStyle: context.teks.bodyStrong,
        labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3),
        padding: EdgeInsets.zero,
        tabs: [
          for (final l in labels)
            Tab(
              height: AppSize.segmen,
              child: Text(l, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
        ],
      ),
    );
  }
}
