import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/surface_card.dart';

/// Layar masuk dan PIN (Console): logo, judul dan keterangan, lalu formulir dalam satu panel.
class LoginLayout extends StatelessWidget {
  const LoginLayout({
    super.key,
    required this.judul,
    required this.keterangan,
    required this.child,
    this.denganLogo = true,
  });

  final String judul;
  final String keterangan;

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
                      // Console: judul langsung di atas latar, tanpa blok warna atau ilustrasi.
                      Semantics(header: true, child: Text(judul, style: context.teks.display)),
                      const SizedBox(height: AppSpacing.s1),
                      Text(keterangan, style: context.teks.caption),
                      const SizedBox(height: AppSpacing.s5),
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
