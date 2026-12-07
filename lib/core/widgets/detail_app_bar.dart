import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Bilah atas satu-satunya untuk halaman rincian (Notifikasi, Detail Pasien, Kajian, Lab, Tren, PDF):
/// tombol Kembali, judul, keterangan kecil di bawah judul, dan [bottom] opsional (mis. garis progres).
/// Latar menyatu dengan halaman; judul rata kiri.
class DetailAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DetailAppBar({super.key, required this.title, this.subtitle, this.bottom});

  static const _tinggi = AppSpacing.minTouch + AppSpacing.s4 + AppSpacing.s05 * 2;

  final String title;

  /// Biasanya `Text` bergaya `caption` dengan `overflow: ellipsis`; boleh `Text.rich`.
  final Widget? subtitle;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize => Size.fromHeight(_tinggi + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    final bisaKembali = context.canPop();
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: c.canvas,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      toolbarHeight: _tinggi,
      leadingWidth: bisaKembali ? AppSpacing.minTouch + AppSpacing.s2 : 0,
      titleSpacing: bisaKembali ? AppSpacing.s1 : AppSpacing.s4,
      leading: bisaKembali
          ? Padding(
              padding: const EdgeInsets.only(left: AppSpacing.s2),
              child: IconButton(
                tooltip: 'Kembali',
                onPressed: () => context.pop(),
                icon: const Icon(Icons.chevron_left_rounded, size: AppSize.icon + AppSpacing.s1),
              ),
            )
          : null,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: context.teks.title, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          ?subtitle,
        ],
      ),
      bottom: bottom,
    );
  }
}
