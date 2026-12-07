import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Bar tombol di bawah halaman rincian: satu tombol sekunder (kiri) dan satu tombol utama (kanan).
/// Hanya untuk navigasi/melihat (tanpa aksi tulis). Tombol dengan `onPressed` null tampil nonaktif.
class BottomBar extends StatelessWidget {
  const BottomBar({
    super.key,
    required this.secondaryLabel,
    required this.onSecondary,
    required this.primaryLabel,
    required this.onPrimary,
    this.primaryFlex = 1,
  });

  final String secondaryLabel;
  final VoidCallback? onSecondary;
  final String primaryLabel;
  final VoidCallback? onPrimary;

  /// Lebar relatif tombol utama terhadap tombol sekunder.
  final int primaryFlex;

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    return Material(
      color: c.surfaceRaised,
      shape: Border(top: BorderSide(color: c.line)),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s4),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.tonal(
                  onPressed: onSecondary,
                  style: FilledButton.styleFrom(backgroundColor: c.brandSoft, foregroundColor: c.brand),
                  child: Text(secondaryLabel),
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                flex: primaryFlex,
                child: FilledButton(onPressed: onPrimary, child: Text(primaryLabel)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
