import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Latar bersama dengan gradasi dan aksen kesehatan yang lembut.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.warna;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, 0.3, 0.7, 1],
          colors: [colors.brandSoft, colors.surfaceRaised, colors.surfaceRaised, colors.brandSoft],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -60,
            top: 70,
            child: ExcludeSemantics(
              child: Icon(Icons.local_hospital_rounded, size: 200, color: colors.brand.withValues(alpha: 0.035)),
            ),
          ),
          Positioned(
            left: -70,
            bottom: 30,
            child: ExcludeSemantics(
              child: Icon(Icons.favorite_rounded, size: 180, color: colors.brand.withValues(alpha: 0.035)),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
