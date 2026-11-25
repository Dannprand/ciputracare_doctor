import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_colors.dart';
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

class AppTabBar extends StatelessWidget {
  const AppTabBar({super.key, required this.selectedIndex, required this.onSelected});
  final int selectedIndex;
  final ValueChanged<int> onSelected;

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
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(children: [
            for (var i = 0; i < _tabs.length; i++)
              Expanded(
                child: Semantics(
                  button: true,
                  selected: i == selectedIndex,
                  label: 'Tab ${_tabs[i].$3}',
                  excludeSemantics: true,
                  child: InkWell(
                    onTap: () => onSelected(i),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: i == selectedIndex ? c.chromeStrong : Colors.transparent,
                          ),
                          alignment: Alignment.center,
                          child: i == 2
                              ? i != selectedIndex
                                  ? Image.asset('assets/images/logo_cipcare_outer.png', width: 26, height: 26, fit: BoxFit.contain, color: c.inkMuted)
                                  : ColorFiltered(
                                  colorFilter: ColorFilter.mode(
                                    i == selectedIndex ? c.onChrome : c.inkMuted,
                                    BlendMode.srcIn,
                                  ),
                                  child: ColorFiltered(
                                    colorFilter: const ColorFilter.matrix(<double>[
                                      0, 0, 0, 0, 255,
                                      0, 0, 0, 0, 255,
                                      0, 0, 0, 0, 255,
                                      0.5, 0.5, 0.5, 0, -80,
                                    ]),
                                    child: Image.asset('assets/images/logo_cipcare_bnw.png', width: 26, height: 26, fit: BoxFit.contain),
                                  ),
                                )
                              : Icon(i == selectedIndex ? _tabs[i].$2 : _tabs[i].$1,
                                  size: 20, color: i == selectedIndex ? c.onChrome : c.inkMuted),
                        ),
                        const SizedBox(height: 2),
                        Text(_tabs[i].$3, maxLines: 1, style: context.teks.small.copyWith(
                          color: i == selectedIndex ? c.ink : c.inkMuted,
                          fontWeight: i == selectedIndex ? FontWeight.w700 : FontWeight.w500,
                        )),
                      ],
                    ),
                  ),
                ),
              ),
          ]),
        ),
      ),
    );
  }
}
