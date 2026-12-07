import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// Kotak kecil berisi ikon berwarna di depan kartu/baris (ringkasan, perhatian, pengaturan).
/// Dekoratif: arti sudah ada di teks sebelahnya, jadi dikeluarkan dari semantik.
class IconTile extends StatelessWidget {
  const IconTile({super.key, required this.icon, required this.color, required this.background});

  final IconData icon;

  /// Warna ikon (mis. `danger`, `amber`, `brand`).
  final Color color;

  /// Latar kotak (mis. `dangerSoft`, `amberSoft`, `brandSoft`).
  final Color background;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: AppSize.iconTile,
        height: AppSize.iconTile,
        decoration: BoxDecoration(color: background, borderRadius: const BorderRadius.all(AppRadius.md)),
        child: Icon(icon, color: color, size: AppSize.iconTileGlyph),
      ),
    );
  }
}
