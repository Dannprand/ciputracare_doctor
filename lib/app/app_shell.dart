import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/motion/app_motion.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: navigationShell,
    bottomNavigationBar: AppTabBar(
      selectedIndex: navigationShell.currentIndex,
      onSelected: (i) => navigationShell.goBranch(i, initialLocation: i == navigationShell.currentIndex),
    ),
  );
}

/// Tab bar bawah: Beranda · IGD · CipCare · Lab · Profil. Tab aktif = lingkaran navy + label tebal.
class AppTabBar extends StatelessWidget {
  const AppTabBar({super.key, required this.selectedIndex, required this.onSelected});
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _cipCare = 2;

  static const _tabs = [
    (Icons.home_outlined, Icons.home, 'Beranda'),
    (Icons.monitor_heart_outlined, Icons.monitor_heart, 'IGD'),
    (null, null, 'CipCare'),
    (Icons.show_chart, Icons.show_chart, 'Lab'),
    (Icons.person_outline, Icons.person, 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    return Material(
      color: c.surfaceRaised,
      shape: Border(top: BorderSide(color: c.line)),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppSize.tabBar,
          child: Row(
            children: [
              for (var i = 0; i < _tabs.length; i++)
                Expanded(
                  child: _TabItem(
                    label: _tabs[i].$3,
                    selected: i == selectedIndex,
                    onTap: () => onSelected(i),
                    ikon: i == _cipCare
                        ? _LogoCipCare(selected: i == selectedIndex)
                        : _IkonTab(_tabs[i], i == selectedIndex),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({required this.label, required this.selected, required this.onTap, required this.ikon});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget ikon;

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    return Semantics(
      button: true,
      selected: selected,
      label: 'Tab $label',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: AppMotion.kurangiGerak(context) ? Duration.zero : AppMotion.cepat,
              curve: AppMotion.masuk,
              width: AppSize.tabBubble,
              height: AppSize.tabBubble,
              decoration: BoxDecoration(shape: BoxShape.circle, color: selected ? c.chromeStrong : Colors.transparent),
              alignment: Alignment.center,
              child: ikon,
            ),
            const SizedBox(height: AppSpacing.s05),
            Text(
              label,
              maxLines: 1,
              style: context.teks.small.copyWith(
                color: selected ? c.ink : c.inkMuted,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IkonTab extends StatelessWidget {
  const _IkonTab(this.tab, this.selected);

  final (IconData?, IconData?, String) tab;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    return Icon(selected ? tab.$2 : tab.$1, size: AppSize.tabIcon, color: selected ? c.onChrome : c.inkMuted);
  }
}

/// Logo CipCare: berwarna samar saat tidak aktif, putih (negatif) di atas lingkaran navy saat aktif.
class _LogoCipCare extends StatelessWidget {
  const _LogoCipCare({required this.selected});

  final bool selected;

  static const _ukuran = AppSize.tabIcon + AppSpacing.s1;

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    if (!selected) {
      return Image.asset(
        'assets/images/logo_cipcare_outer.png',
        width: _ukuran,
        height: _ukuran,
        fit: BoxFit.contain,
        color: c.inkMuted,
      );
    }
    return ColorFiltered(
      colorFilter: ColorFilter.mode(c.onChrome, BlendMode.srcIn),
      child: ColorFiltered(
        colorFilter: const ColorFilter.matrix(<double>[
          0, 0, 0, 0, 255, //
          0, 0, 0, 0, 255,
          0, 0, 0, 0, 255,
          0.5, 0.5, 0.5, 0, -80,
        ]),
        child: Image.asset('assets/images/logo_cipcare_bnw.png', width: _ukuran, height: _ukuran, fit: BoxFit.contain),
      ),
    );
  }
}
