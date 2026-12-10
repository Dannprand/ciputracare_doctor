import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Satu pilihan di [SegmentedTabs]; [count] tampil sebagai angka kecil.
typedef Segmen = ({String label, int? count});

/// Pilihan segmen (Console, sama dengan `PillTabBar`): panel bergaris 1px, segmen terpilih di tint merek bergaris navy, mis. "Pasien saya 3 | Semua IGD 4" atau "Lab | Radiologi | Lainnya".
class SegmentedTabs extends StatelessWidget {
  const SegmentedTabs({super.key, required this.segmen, required this.selected, required this.onChanged});

  final List<Segmen> segmen;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s1),
      decoration: BoxDecoration(
        color: context.warna.surfaceRaised,
        borderRadius: const BorderRadius.all(AppRadius.md),
        border: Border.all(color: context.warna.line, width: AppSize.strokeThin),
      ),
      child: Row(
        children: [
          for (var i = 0; i < segmen.length; i++)
            Expanded(
              child: _Item(segmen: segmen[i], selected: i == selected, onTap: () => onChanged(i)),
            ),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.segmen, required this.selected, required this.onTap});

  final Segmen segmen;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? context.warna.brand : context.warna.inkMuted;
    final count = segmen.count;
    return Semantics(
      button: true,
      selected: selected,
      label: count == null ? segmen.label : '${segmen.label}, $count',
      excludeSemantics: true,
      child: Material(
        color: selected ? context.warna.brandSoft : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(AppRadius.sm),
          side: selected ? BorderSide(color: context.warna.brand, width: AppSize.strokeThin) : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSpacing.minTouch),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    segmen.label,
                    style: context.teks.bodyStrong.copyWith(color: fg),
                    textAlign: TextAlign.center,
                  ),
                ),
                if (count != null) ...[
                  const SizedBox(width: AppSpacing.s2),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s1 + AppSpacing.s05),
                    decoration: BoxDecoration(
                      color: selected ? context.warna.surfaceRaised : context.warna.surfaceSunken,
                      borderRadius: const BorderRadius.all(AppRadius.pill),
                    ),
                    child: Text(
                      '$count',
                      style: context.teks.small.copyWith(color: context.warna.brand, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
