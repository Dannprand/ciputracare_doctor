import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/motion/app_motion.dart';

/// Halaman dengan transisi seragam aplikasi: fade + geser pendek.
/// - [rincian] `true` (default): masuk dari kanan (halaman rincian: pasien, kajian, order lab, notifikasi).
/// - [rincian] `false`: naik dari bawah sedikit (layar masuk: splash, login, PIN).
/// Halaman di bawahnya bergeser sedikit ke kiri & memudar saat halaman baru menutupinya.
CustomTransitionPage<void> halamanApp(LocalKey key, Widget child, {bool rincian = true}) => CustomTransitionPage<void>(
  key: key,
  child: child,
  transitionDuration: rincian ? AppMotion.halaman : const Duration(milliseconds: 450),
  reverseTransitionDuration: AppMotion.halamanKeluar,
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    if (AppMotion.kurangiGerak(context)) return child;
    final masuk = CurvedAnimation(parent: animation, curve: AppMotion.masuk, reverseCurve: AppMotion.keluar);
    final ditutup = CurvedAnimation(parent: secondaryAnimation, curve: AppMotion.masuk, reverseCurve: AppMotion.keluar);

    final geserMasuk = rincian
        ? Tween<Offset>(begin: const Offset(AppMotion.geserHalaman / 360, 0), end: Offset.zero)
        : Tween<Offset>(begin: const Offset(0, 0.035), end: Offset.zero);
    // Halaman lama: geser ke kiri sedikit dan redup saat ditutup halaman rincian.
    final geserLama = Tween<Offset>(begin: Offset.zero, end: const Offset(-8 / 360, 0));

    return SlideTransition(
      position: geserLama.animate(ditutup),
      child: FadeTransition(
        opacity: Tween<double>(begin: 1, end: 0.92).animate(ditutup),
        child: FadeTransition(
          opacity: masuk,
          child: SlideTransition(position: geserMasuk.animate(masuk), child: child),
        ),
      ),
    );
  },
);

/// Wadah cabang tab: pindah tab memudar silang (cross-fade) singkat. Semua tab tetap hidup di belakang layar,
/// sehingga posisi gulir dan isian filter tidak hilang (sama dengan IndexedStack bawaan).
Widget wadahTabMemudar(BuildContext context, StatefulNavigationShell shell, List<Widget> children) =>
    WadahTabMemudar(indeks: shell.currentIndex, children: children);

class WadahTabMemudar extends StatefulWidget {
  const WadahTabMemudar({super.key, required this.indeks, required this.children});

  final int indeks;
  final List<Widget> children;

  @override
  State<WadahTabMemudar> createState() => _WadahTabMemudarState();
}

class _WadahTabMemudarState extends State<WadahTabMemudar> with SingleTickerProviderStateMixin {
  late final AnimationController _kontrol = AnimationController(vsync: this, duration: AppMotion.cepat, value: 1);
  late final CurvedAnimation _kurva = CurvedAnimation(parent: _kontrol, curve: AppMotion.masuk);
  late final Animation<double> _kurvaKeluar = ReverseAnimation(_kurva);

  /// Tab sebelumnya selama memudar keluar; `null` bila tidak ada animasi berjalan.
  int? _sebelumnya;

  @override
  void didUpdateWidget(WadahTabMemudar lama) {
    super.didUpdateWidget(lama);
    if (lama.indeks == widget.indeks) return;
    if (AppMotion.kurangiGerak(context)) {
      _sebelumnya = null;
      _kontrol.value = 1;
      return;
    }
    _sebelumnya = lama.indeks;
    _kontrol.forward(from: 0).whenComplete(() {
      if (mounted) setState(() => _sebelumnya = null);
    });
  }

  @override
  void dispose() {
    _kurva.dispose();
    _kontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      for (var i = 0; i < widget.children.length; i++) _tab(i),
    ],
  );

  Widget _tab(int i) {
    final aktif = i == widget.indeks;
    final keluar = i == _sebelumnya;
    final tampil = aktif || keluar;
    // Struktur widget SAMA untuk setiap tab dan setiap keadaan: bila bentuknya berubah saat pindah tab,
    // Flutter memasang ulang isinya dan state tab (posisi gulir, filter) hilang.
    final opasitas = aktif ? _kurva : (keluar ? _kurvaKeluar : kAlwaysCompleteAnimation);
    // Tab yang tidak tampil: tetap terpasang (state aman) tetapi tidak digambar, tidak menerima sentuhan,
    // tidak dibaca pembaca layar, dan tidak menjalankan animasi.
    return TickerMode(
      enabled: tampil,
      child: Offstage(
        offstage: !tampil,
        child: ExcludeSemantics(
          excluding: !aktif,
          child: IgnorePointer(
            ignoring: !aktif,
            child: FadeTransition(opacity: opasitas, child: widget.children[i]),
          ),
        ),
      ),
    );
  }
}
