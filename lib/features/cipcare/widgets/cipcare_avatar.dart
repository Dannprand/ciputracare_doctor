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

  /// Dibuat dari cipcare-idle1.glb dengan `gltfpack -si 0.1 -sp` (10 Des 2026). `-sp` menjaga sambungan UV,
  /// jadi tekstur tidak bergaris; jangan pakai `-sa` atau `-cc` (dekoder meshopt diunduh dari CDN).
  static const asset ='assets/models/cipcare-idle1-opt.glb';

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
          // Template paket hanya memberi tinggi 100% ke body; html ikut 100% agar elemen model selalu
          // mengisi WebView.
          relatedCss: 'html { height: 100%; overflow: hidden; }',
          // Kotak pembatas model (±0,02 m) dihitung tanpa kepala karena animasi idle menggeser rangka,
          // jadi pembingkaian otomatis memotong kepala. Sasaran dan jarak kamera diatur manual
          // (diukur di perangkat lewat DevTools, 10 Des 2026).
          cameraTarget: 'auto 0.0105m auto',
          cameraOrbit: '0deg 80deg 0.045m',
          minCameraOrbit: 'auto auto 0.045m',
          maxCameraOrbit: 'auto auto 0.045m',
          loading: Loading.eager,
        ),
      ),
    ),
  );
}
