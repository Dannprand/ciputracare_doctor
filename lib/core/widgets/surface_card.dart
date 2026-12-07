import 'package:flutter/material.dart';

import '../motion/app_motion.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Nada kartu. Warna hanya untuk hal penting: merah = kritis, kuning = perlu perhatian, hijau = selesai,
/// biru lembut = ringkasan/keterangan; selain itu [plain].
enum CardTone {
  plain,
  info,
  danger,

  /// Merah penuh: hanya untuk nilai kritis yang belum dikonfirmasi.
  dangerSolid,
  warn,
  success;

  Color fill(AppColors c) => switch (this) {
    plain => c.surfaceRaised,
    info => c.brandSoft,
    danger => c.dangerSoft,
    dangerSolid => c.dangerFill,
    warn => c.amberSoft,
    success => c.successSoft,
  };

  Color border(AppColors c) => switch (this) {
    plain => c.line,
    info => c.brandPastel,
    danger => c.danger.withValues(alpha: 0.5),
    dangerSolid => c.dangerFill,
    warn => c.amber.withValues(alpha: 0.45),
    success => c.success.withValues(alpha: 0.35),
  };
}

/// Satu-satunya kartu aplikasi: latar rata, garis tepi tipis, tanpa bayangan/gradasi.
/// Bila [onTap] diisi kartu bisa diketuk dan mengecil sedikit saat ditekan (umpan balik langsung).
/// Untuk daftar baris yang dipisah garis pakai `ListCard`.
class SurfaceCard extends StatefulWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.s4),
    this.tone = CardTone.plain,
    this.tegas = false,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final CardTone tone;

  /// Garis tepi lebih tebal untuk hal yang harus segera terlihat (mis. nilai kritis baru).
  final bool tegas;

  /// Bila null kartu hanya untuk dibaca.
  final VoidCallback? onTap;

  @override
  State<SurfaceCard> createState() => _SurfaceCardState();
}

class _SurfaceCardState extends State<SurfaceCard> {
  bool _ditekan = false;

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    final isi = Padding(padding: widget.padding, child: widget.child);
    final kartu = Material(
      color: widget.tone.fill(c),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(AppRadius.lg),
        side: BorderSide(
          color: widget.tone.border(c),
          width: widget.tegas ? AppSize.strokeEmphasis : AppSize.strokeThin,
        ),
      ),
      child: widget.onTap == null
          ? isi
          : InkWell(onTap: widget.onTap, onHighlightChanged: (v) => setState(() => _ditekan = v), child: isi),
    );
    if (widget.onTap == null) return kartu;
    return AnimatedScale(
      scale: _ditekan && !AppMotion.kurangiGerak(context) ? AppSize.pressScale : 1,
      duration: AppMotion.tekan,
      curve: AppMotion.masuk,
      child: kartu,
    );
  }
}
