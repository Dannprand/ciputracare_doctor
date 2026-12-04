import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../../app/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_background.dart';
import 'auth_controller.dart';
import 'auth_layout.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> with SingleTickerProviderStateMixin {
  late final AnimationController _animasi;
  bool _sudahBerpindah = false;

  @override
  void initState() {
    super.initState();
    _animasi = AnimationController(vsync: this)..addStatusListener(_saatAnimasiBerubah);
  }

  @override
  void dispose() {
    _animasi.dispose();
    super.dispose();
  }

  void _saatAnimasiBerubah(AnimationStatus status) {
    if (status == AnimationStatus.completed) _masukKeTujuan();
  }

  void _animasiDimuat(LottieComposition composition) {
    if (MediaQuery.disableAnimationsOf(context)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _masukKeTujuan());
      return;
    }
    _animasi.duration = composition.duration;
    _animasi.forward(from: 0);
  }

  void _masukKeTujuan() {
    if (!mounted || _sudahBerpindah) return;
    _sudahBerpindah = true;
    final auth = ref.read(authControllerProvider);
    final tujuan = switch (auth.status) {
      AuthStatus.keluar => Routes.login,
      AuthStatus.terkunci => Routes.pin,
      AuthStatus.masuk when auth.perluBuatPin => Routes.pinBuat,
      AuthStatus.masuk => Routes.beranda,
    };
    context.go(tujuan);
  }

  @override
  Widget build(BuildContext context) {
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final colors = context.warna;
    return Scaffold(
      backgroundColor: colors.surfaceRaised,
      body: AppBackground(
        child: Center(
          child: Hero(
            tag: reducedMotion ? 'doctor-lottie-static-splash' : 'doctor-lottie',
            child: IlustrasiDokter(
              ukuran: 260,
              controller: _animasi,
              onLoaded: _animasiDimuat,
              onError: () => WidgetsBinding.instance.addPostFrameCallback((_) => _masukKeTujuan()),
            ),
          ),
        ),
      ),
    );
  }
}
