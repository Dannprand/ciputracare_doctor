import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';

/// Kerangka bersama untuk layar masuk dan PIN.
class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, required this.child});

  final Widget child;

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
                    constraints: const BoxConstraints(minHeight: 210),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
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
                            child: Opacity(
                              opacity: 0.06,
                              child: Image.asset('assets/images/White Medical Wave Logo.png', width: 350),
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
                              border: Border.all(color: colors.onChrome.withValues(alpha: 0.06), width: 55),
                            ),
                          ),
                        ),
                        SafeArea(
                          bottom: false,
                          child: Center(child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/White Medical Wave Logo.png',
                              height: 95,
                              fit: BoxFit.contain,
                              excludeFromSemantics: true,
                            ),
                            const SizedBox(height: 10),
                            Text('CiputraCare Doctor', style: context.teks.title.copyWith(color: colors.onChrome)),
                          ],
                            )),
                        ),
                      ],
                    ),
                    ),
                  ),
                  Container(
                      decoration: BoxDecoration(
                        color: colors.surfaceRaised,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                      ),
                      child: SafeArea(
                        top: false,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 480),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(24, 48, 24, 12),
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
