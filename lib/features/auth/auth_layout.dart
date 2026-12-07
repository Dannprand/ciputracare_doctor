import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_background.dart';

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
<<<<<<< HEAD
    controller: controller,
    repeat: false,
    animate: controller == null && !MediaQuery.disableAnimationsOf(context),
    onLoaded: onLoaded,
=======
    animate: !MediaQuery.disableAnimationsOf(context),
    repeat: false,
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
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

/// Layar masuk dengan ilustrasi dan formulir yang dapat digulir.
class LoginLayout extends StatelessWidget {
  const LoginLayout({super.key, required this.header, required this.child});

  final Widget header;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.warna;
    return Scaffold(
      backgroundColor: colors.surfaceRaised,
      body: AppBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter, vertical: 12),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: (constraints.maxHeight - 24).clamp(0, double.infinity)),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              'assets/images/logo_lengkap_transparan.png',
                              height: 52,
                              fit: BoxFit.contain,
                              semanticLabel: 'Ciputra Hospital Surabaya',
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Hero(tag: 'doctor-lottie', child: header),
                        ),
                        const SizedBox(height: 8),
                        child,
                      ],
                    ),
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

/// Kerangka bersama untuk layar masuk dan PIN.
class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, required this.child, this.header, this.latarTerang = false});

  final Widget child;
  final Widget? header;
  final bool latarTerang;

  @override
  Widget build(BuildContext context) {
    final colors = context.warna;
    return Scaffold(
      backgroundColor: colors.chromeStrong,
      body: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 230),
                      decoration: BoxDecoration(
                        color: latarTerang ? Colors.white : null,
                        gradient: latarTerang
                            ? null
                            : LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [colors.chrome, colors.chromeStrong],
                              ),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        clipBehavior: Clip.hardEdge,
                        children: [
                          Positioned(
                            right: -75,
                            top: -90,
                            child: ExcludeSemantics(
                              child: Icon(
                                Icons.local_hospital_rounded,
                                size: 280,
                                color: (latarTerang ? colors.brand : colors.onChrome).withValues(alpha: 0.05),
                              ),
                            ),
                          ),
                          Positioned(
                            left: -130,
                            bottom: -180,
                            child: Container(
                              width: 340,
                              height: 340,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: (latarTerang ? colors.brand : colors.onChrome).withValues(alpha: 0.06),
                                  width: 55,
                                ),
                              ),
                            ),
                          ),
                          SafeArea(
                            bottom: false,
                            child: Center(
                              child:
                                  header ??
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/images/logo_ikon.png',
                                        height: 95,
                                        fit: BoxFit.contain,
                                        excludeFromSemantics: true,
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        'CiputraCare Doctor',
                                        style: context.teks.title.copyWith(color: colors.onChrome),
                                      ),
                                    ],
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: colors.surfaceRaised,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                      boxShadow: latarTerang
                          ? [
                              BoxShadow(
                                color: colors.chromeStrong.withValues(alpha: 0.08),
                                blurRadius: 20,
                                offset: const Offset(0, -4),
                              ),
                            ]
                          : null,
                    ),
                    child: SafeArea(
                      top: false,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(AppSpacing.gutter, latarTerang ? 20 : 48, AppSpacing.gutter, 12),
                            child: DefaultTextStyle(style: context.teks.body, child: child),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
