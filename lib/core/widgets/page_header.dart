import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Satu keterangan berikon di bawah judul header, mis. tanggal atau shift.
typedef HeaderInfo = ({IconData icon, String teks});

/// Judul halaman utama dengan identitas unit dan akses notifikasi.
class PageHeader extends StatelessWidget {
  const PageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.info = const [],
    this.label = 'CiputraCare Doctor',
    this.badgeCount = 0,
    this.onNotifikasi,
  });

  final String title;
  final String? subtitle;

  /// Keterangan berikon (chip) di bawah judul/subjudul, mis. tanggal & shift di Beranda.
  final List<HeaderInfo> info;

  /// Label kecil di samping logo, mis. "Emergency Unit".
  final String label;

  /// Jumlah notifikasi belum dibaca; 0 = tanpa badge.
  final int badgeCount;

  /// Lonceng hanya tampil bila diisi.
  final VoidCallback? onNotifikasi;

  @override
  Widget build(BuildContext context) {
    final bellLabel = badgeCount > 0 ? 'Notifikasi, $badgeCount belum dibaca' : 'Notifikasi';
    return AnnotatedRegion<SystemUiOverlayStyle>(
<<<<<<< HEAD
      value: SystemUiOverlayStyle.light,
      child: Container(
        decoration: BoxDecoration(
          color: context.warna.chrome,
          border: Border(
            bottom: BorderSide(color: context.warna.gold, width: AppSize.accentLine),
          ),
        ),
        child: Stack(
          children: [
            const Positioned(right: -AppSpacing.s4, bottom: -AppSpacing.s6, child: _PlusDecor()),
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s3, AppSpacing.s4, AppSpacing.s4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // Logo menyentuh tepi gambarnya; beri jarak di dalam kotak agar tidak terpotong sudut.
                        Container(
                          width: AppSize.logo,
                          height: AppSize.logo,
                          padding: const EdgeInsets.all(AppSpacing.s05),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: const BorderRadius.all(AppRadius.md),
                          ),
                          child: Image.asset(
                            'assets/images/logo_ikon_transparan.png',
                            fit: BoxFit.contain,
                            color: context.warna.onChrome,
                            excludeFromSemantics: true,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s2),
                        Expanded(
                          child: Text(
                            label,
                            style: context.teks.caption.copyWith(
                              color: context.warna.onChrome,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (onNotifikasi != null) _BellButton(count: badgeCount, onPressed: onNotifikasi!),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s3),
                    Semantics(
                      header: true,
                      child: Text(title, style: context.teks.titleLg.copyWith(color: context.warna.onChrome)),
                    ),
                    if (subtitle != null)
                      Text(subtitle!, style: context.teks.caption.copyWith(color: context.warna.onBrandMuted)),
                    if (info.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.s2),
                      Wrap(
                        spacing: AppSpacing.s2,
                        runSpacing: AppSpacing.s2,
                        children: [for (final i in info) _InfoChip(info: i)],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pil tembus pandang (senada tombol lonceng): ikon kecil + teks.
class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.info});

  final HeaderInfo info;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3, vertical: AppSpacing.s1 + AppSpacing.s05),
      decoration: BoxDecoration(color: context.warna.brandDecor, borderRadius: const BorderRadius.all(AppRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(info.icon, size: AppSize.iconSm, color: context.warna.onBrandMuted),
          const SizedBox(width: AppSpacing.s1 + AppSpacing.s05),
          Text(
            info.teks,
            style: context.teks.caption.copyWith(color: context.warna.onChrome, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton({required this.count, required this.onPressed});

  final int count;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final label = count > 0 ? 'Notifikasi, $count belum dibaca' : 'Notifikasi';
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: AppSpacing.minTouch,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: IconButton(
                onPressed: onPressed,
                tooltip: label,
                style: IconButton.styleFrom(backgroundColor: context.warna.brandDecor),
                icon: Icon(Icons.notifications_none, color: context.warna.onChrome, size: AppSize.icon),
              ),
            ),
            if (count > 0)
              Positioned(
                top: -AppSpacing.s1,
                right: -AppSpacing.s1,
                child: IgnorePointer(
                  child: Container(
                    constraints: const BoxConstraints(minWidth: AppSize.badge, minHeight: AppSize.badge),
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s1),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: context.warna.dangerFill,
                      borderRadius: BorderRadius.all(AppRadius.pill),
                    ),
                    child: Text(
                      count > 9 ? '9+' : '$count',
                      style: context.teks.small.copyWith(color: context.warna.onDanger, fontWeight: FontWeight.w700),
                    ),
=======
      value: SystemUiOverlayStyle.dark,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: AppSpacing.header,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/logo_ikon_transparan.png',
                    width: 44,
                    height: 44,
                    excludeFromSemantics: true,
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
                  ),
                  const SizedBox(width: AppSpacing.s3),
                  Expanded(
                    child: Text(label, style: context.teks.caption.copyWith(color: context.warna.brand)),
                  ),
                  if (onNotifikasi != null)
                    Badge(
                      isLabelVisible: badgeCount > 0,
                      label: Text(badgeCount > 9 ? '9+' : '$badgeCount'),
                      child: Semantics(
                        label: bellLabel,
                        button: true,
                        onTap: onNotifikasi,
                        excludeSemantics: true,
                        child: IconButton.filledTonal(
                          tooltip: bellLabel,
                          onPressed: onNotifikasi,
                          icon: const Icon(Icons.notifications_none),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.s3),
              Semantics(header: true, child: Text(title, style: context.teks.title)),
              if (subtitle?.isNotEmpty == true || info.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.s1),
                Text(
                  [if (subtitle?.isNotEmpty == true) subtitle!, ...info.map((item) => item.teks)].join(' · '),
                  style: context.teks.small,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
