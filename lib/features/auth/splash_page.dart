import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../core/motion/app_motion.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import 'auth_controller.dart';

/// Splash saat aplikasi dibuka dari awal (±1,3 detik).
///
/// Bingkai pertama sama persis dengan layar peluncuran native (latar polos + logo di tengah, lebar [lebarLogo]),
/// jadi tidak ada lompatan dari native ke Flutter. Lalu: kilau menyapu goresan logo → nama aplikasi muncul →
/// pindah ke tujuan sesuai status sesi (login, PIN, buat PIN, atau Beranda). Sesi sudah dibaca di `main()`,
/// jadi splash tidak menunggu apa pun selain animasinya.
class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  /// Lebar logo (dp). Harus sama dengan ukuran logo di drawable native Android & LaunchImage iOS.
  static const lebarLogo = 120.0;

  static const _aset = 'assets/images/logo_lengkap_transparan.png';
  static const _rasio = 966 / 1629; // tinggi / lebar gambar

  /// Total durasi animasi.
  static const durasi = Duration(milliseconds: 1300);

  /// Durasi singkat bila pengguna mengurangi gerak: tampil langsung, lalu pindah.
  static const durasiKurangiGerak = Duration(milliseconds: 300);

  /// Gambar logo yang diperkecil sesuai kepadatan layar agar hemat memori.
  static ImageProvider logo(double devicePixelRatio) =>
      ResizeImage(const AssetImage(_aset), width: (lebarLogo * devicePixelRatio).round());

  /// Muat logo ke cache sebelum `runApp` agar bingkai pertama Flutter sudah berisi logo
  /// (tanpa ini ada kedip kosong antara layar native dan splash).
  static Future<void> siapkan() async {
    final views = ui.PlatformDispatcher.instance.views;
    if (views.isEmpty) return;
    final selesai = Completer<void>();
    final aliran = logo(views.first.devicePixelRatio).resolve(ImageConfiguration.empty);
    late final ImageStreamListener pendengar;
    void akhiri() {
      if (!selesai.isCompleted) selesai.complete();
      aliran.removeListener(pendengar);
    }

    pendengar = ImageStreamListener((_, _) => akhiri(), onError: (_, _) => akhiri());
    aliran.addListener(pendengar);
    await selesai.future.timeout(const Duration(seconds: 2), onTimeout: () {});
  }

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> with SingleTickerProviderStateMixin {
  late final AnimationController _kontrol = AnimationController(vsync: this)..addStatusListener(_saatStatus);
  bool _sudahBerpindah = false;
  bool _mulai = false;

  /// Tahapan di dalam [SplashPage.durasi]: diam sebentar (cocok dengan layar native) → kilau → nama aplikasi.
  static const _kilau = Interval(0.12, 0.62, curve: Curves.easeInOutCubic);
  static const _nama = Interval(0.42, 0.78, curve: Curves.easeOutCubic);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_mulai) return;
    _mulai = true;
    final kurangi = AppMotion.kurangiGerak(context);
    _kontrol.duration = kurangi ? SplashPage.durasiKurangiGerak : SplashPage.durasi;
    _kontrol.forward();
  }

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  void _saatStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) _masukKeTujuan();
  }

  void _masukKeTujuan() {
    if (!mounted || _sudahBerpindah) return;
    _sudahBerpindah = true;
    final auth = ref.read(authControllerProvider);
    context.go(switch (auth.status) {
      AuthStatus.keluar => Routes.login,
      AuthStatus.terkunci => Routes.pin,
      AuthStatus.masuk when auth.perluBuatPin => Routes.pinBuat,
      AuthStatus.masuk => Routes.beranda,
    });
  }

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    final kurangi = AppMotion.kurangiGerak(context);
    final gelap = Theme.of(context).brightness == Brightness.dark;
    final tinggiLogo = SplashPage.lebarLogo * SplashPage._rasio;
    final logo = Image(
      image: SplashPage.logo(MediaQuery.devicePixelRatioOf(context)),
      width: SplashPage.lebarLogo,
      height: tinggiLogo,
      fit: BoxFit.contain,
      // Mode gelap: logo navy diwarnai terang agar terbaca (sama dengan logo layar native mode gelap).
      color: gelap ? warna.brandStrong : null,
      colorBlendMode: gelap ? BlendMode.srcIn : null,
      semanticLabel: 'Ciputra Hospital Surabaya',
      gaplessPlayback: true,
    );

    return Scaffold(
      // Polos, sama dengan latar layar native (tanpa gradasi).
      backgroundColor: warna.surfaceRaised,
      body: AnimatedBuilder(
        animation: _kontrol,
        builder: (context, _) {
          final kilau = kurangi ? 1.0 : _kilau.transform(_kontrol.value);
          final nama = kurangi ? 1.0 : _nama.transform(_kontrol.value);
          return Stack(
            children: [
              // Logo tepat di tengah layar, seperti layar native.
              Center(child: _Kilau(posisi: kilau, child: logo)),
              Center(
                child: Transform.translate(
                  offset: Offset(0, tinggiLogo / 2 + 36 + (1 - nama) * 8),
                  child: Opacity(
                    opacity: nama,
                    child: Text('CiputraCare Doctor', style: context.teks.titleLg, textAlign: TextAlign.center),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Pita cahaya yang menyapu [child] secara diagonal (kiri-bawah → kanan-atas, searah goresan logo).
/// [posisi] 0 = belum mulai (tampilan sama persis dengan logo asli), 1 = sudah lewat.
class _Kilau extends StatelessWidget {
  const _Kilau({required this.posisi, required this.child});

  final double posisi;
  final Widget child;

  static const _lebar = 0.18;

  @override
  Widget build(BuildContext context) {
    if (posisi <= 0 || posisi >= 1) return child;
    // Dari -lebar sampai 1+lebar agar pita masuk dan keluar sepenuhnya di luar logo.
    final p = -_lebar + posisi * (1 + 2 * _lebar);
    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (rect) => LinearGradient(
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
        colors: const [Color(0x00FFFFFF), Color(0x8CFFFFFF), Color(0x00FFFFFF)],
        stops: [(p - _lebar).clamp(0.0, 1.0), p.clamp(0.0, 1.0), (p + _lebar).clamp(0.0, 1.0)],
      ).createShader(rect),
      child: child,
    );
  }
}
