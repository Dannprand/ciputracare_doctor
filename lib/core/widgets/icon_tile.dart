import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// Ikon kecil di depan baris (perhatian, pengaturan). Ikon saja, tanpa kotak atau latar: isinya hanya
/// ikon, jadi wadah tidak menambah arti. Ruang [AppSize.iconTile] tetap dipakai agar teks di sebelahnya
/// sejajar antarbaris. Dekoratif: arti sudah ada di teks sebelahnya, jadi dikeluarkan dari semantik.
class IconTile extends StatelessWidget {
  const IconTile({super.key, required this.icon, required this.color, this.background});

  final IconData icon;

  /// Warna ikon (mis. `danger`, `amber`, `brand`).
  final Color color;

  /// Tidak dipakai lagi (dulu latar kotak); dibiarkan agar pemanggil lama tetap jalan.
  final Color? background;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: AppSize.iconTile,
      child: Icon(icon, color: color, size: AppSize.iconTileGlyph),
    ),
  );
}
