import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/hero_card.dart';
import '../../core/widgets/surface_card.dart';

class IlustrasiDokter extends StatelessWidget {
  const IlustrasiDokter({super.key, this.ukuran = 190, this.controller, this.onLoaded, this.onError});

  final double ukuran;
  final AnimationController? controller;
  final ValueChanged<LottieComposition>? onLoaded;
  final VoidCallback? onError;

  @override
  Widget build(BuildContext context) => Lottie.asset(
    'assets/design/Doctor.lottie',
    height: ukuran,
    width: ukuran,
    fit: BoxFit.contain,
    controller: controller,
    repeat: false,
    animate: controller == null && !MediaQuery.disableAnimationsOf(context),
    onLoaded: onLoaded,
    decoder: (bytes) => LottieComposition.decodeZip(
      bytes,
      filePicker: (files) {
        for (final file in files) {
          if (file.name.startsWith('animations/') && file.name.endsWith('.json')) return file;
        }
        return null;
      },
    ),
    errorBuilder: (context, error, stackTrace) {
      onError?.call();
      return Image.asset('assets/images/logo_ikon.png', height: ukuran / 2);
    },
  );
}

/// Layar masuk dan PIN, sebahasa dengan Beranda: logo, kartu hero berisi judul + ilustrasi,
/// lalu formulir dalam satu kartu.
class LoginLayout extends StatelessWidget {
  const LoginLayout({
    super.key,
    required this.judul,
    required this.keterangan,
    required this.header,
    required this.child,
    this.denganLogo = true,
  });

  final String judul;
  final String keterangan;

  /// Ilustrasi, di lingkaran terang di sisi kanan kartu hero.
  final Widget header;

  /// Logo rumah sakit di atas. Layar PIN menyembunyikannya agar papan angka muat tanpa menggulir.
  final bool denganLogo;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.warna;
    return Scaffold(
      backgroundColor: colors.canvas,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s3),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: (constraints.maxHeight - AppSpacing.s3 * 2).clamp(0, double.infinity),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (denganLogo) ...[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Image.asset(
                            'assets/images/logo_lengkap_transparan.png',
                            height: AppSize.button,
                            fit: BoxFit.contain,
                            // Logo navy tidak terbaca di latar gelap, jadi diwarnai seperti di PageHeader.
                            color: Theme.of(context).brightness == Brightness.dark ? colors.brand : null,
                            semanticLabel: 'Ciputra Hospital Surabaya',
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s4),
                      ],
                      HeroSurface(
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Semantics(
                                    header: true,
                                    child: Text(judul, style: context.teks.display.copyWith(color: colors.onBrand)),
                                  ),
                                  const SizedBox(height: AppSpacing.s1),
                                  Text(keterangan, style: context.teks.caption.copyWith(color: colors.onBrand)),
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.s3),
                            DecoratedBox(
                              decoration: BoxDecoration(color: colors.onBrand, shape: BoxShape.circle),
                              child: Hero(tag: 'doctor-lottie', child: header),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s3),
                      SurfaceCard(padding: const EdgeInsets.all(AppSpacing.s5), child: child),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
