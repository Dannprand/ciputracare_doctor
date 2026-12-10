import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

import '../../../core/theme/app_colors.dart';

/// Pembuat model 3D. Diganti di test karena WebView tidak ada di sana.
final cipcareModelProvider = Provider<Widget Function(bool interaktif)>(
  (ref) =>
      (interaktif) => CipCareAvatar(interaktif: interaktif),
);

/// Model 3D CipCare (animasi idle). Tinggi diatur pemanggil; model mengisi ruangnya.
/// [interaktif] = bisa diputar dengan jari (hanya di layar awal, agar obrolan tetap bisa digulir).
class CipCareAvatar extends StatelessWidget {
  const CipCareAvatar({super.key, required this.interaktif});

  static const asset = 'assets/models/cipcare-idle1-opt.glb';

  final bool interaktif;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Karakter CipCare',
    child: ExcludeSemantics(
      child: IgnorePointer(
        ignoring: !interaktif,
        child: ModelViewer(
          src: asset,
          alt: 'Karakter CipCare',
          backgroundColor: context.warna.canvas,
          autoPlay: true,
          cameraControls: interaktif,
          disableZoom: true,
          disablePan: true,
          ar: false,
          interactionPrompt: InteractionPrompt.none,
          shadowIntensity: 0,
          loading: Loading.eager,
        ),
      ),
    ),
  );
}
