import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Bilah atas satu-satunya untuk halaman rincian (Notifikasi, Detail Pasien, Kajian, Lab, Tren, PDF):
/// tombol Kembali, judul, keterangan kecil di bawah judul, dan [bottom] opsional (mis. garis progres).
/// Latar menyatu dengan halaman; judul rata kiri.
class DetailAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DetailAppBar({super.key, required this.title, this.subtitle, this.bottom, this.tambahan = 0});

  static const _tinggi = AppSpacing.minTouch + AppSpacing.s4 + AppSpacing.s05 * 2;

  final String title;

  /// Biasanya `Text` bergaya `caption` (boleh `Text.rich`); beri [tambahan] bila bisa dua baris.
  final Widget? subtitle;
  final PreferredSizeWidget? bottom;

  /// Tinggi ekstra bila [subtitle] boleh dua baris atau huruf diperbesar.
  final double tambahan;

  /// Nilai [tambahan] agar judul dan [subtitle] muat dua baris, mengikuti skala huruf.
  static double duaBaris(BuildContext context) {
    final skala = MediaQuery.textScalerOf(context).scale(1);
    final isi = (AppSpacing.s8 * 2 + AppSpacing.s3) * skala;
    return isi > _tinggi ? isi - _tinggi + AppSpacing.s1 : AppSpacing.s3;
  }

  @override
  Size get preferredSize => Size.fromHeight(_tinggi + tambahan + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    final bisaKembali = context.canPop();
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: c.canvas,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      toolbarHeight: _tinggi + tambahan,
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
      // AppBar bawaan memaksa judul satu baris berelipsis; di sini teks boleh turun baris.
      title: DefaultTextStyle.merge(
        softWrap: true,
        overflow: TextOverflow.clip,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(header: true, child: Text(title, style: context.teks.title, maxLines: 2)),
            ?subtitle,
          ],
        ),
      ),
      bottom: bottom,
    );
  }
}
