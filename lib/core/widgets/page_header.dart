import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Satu keterangan berikon di bawah judul header, mis. tanggal atau shift.
typedef HeaderInfo = ({IconData icon, String teks});

/// Header halaman utama (Beranda, IGD, Lab, Profil, CipCare): logo (+ label), lonceng notifikasi di kanan atas,
/// judul besar, subjudul, dan keterangan berikon. Latar menyatu dengan halaman (tanpa blok warna atau garis),
/// sejajar dengan gutter isi halaman.
class PageHeader extends StatelessWidget {
  const PageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.info = const [],
    this.label,
    this.badgeCount = 0,
    this.onNotifikasi,
  });

  final String title;
  final String? subtitle;

  /// Keterangan berikon di bawah judul/subjudul, mis. tanggal & shift di Beranda.
  final List<HeaderInfo> info;

  /// Label kecil di samping logo, mis. "Laboratorium". Tanpa label hanya logo yang tampil.
  final String? label;

  /// Jumlah notifikasi belum dibaca; 0 = tanpa badge.
  final int badgeCount;

  /// Lonceng hanya tampil bila diisi.
  final VoidCallback? onNotifikasi;

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    final gelap = Theme.of(context).brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: gelap ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s3, AppSpacing.s4, AppSpacing.s3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/logo_ikon_transparan.png',
                    width: AppSize.logo,
                    height: AppSize.logo,
                    fit: BoxFit.contain,
                    color: gelap ? c.brand : null,
                    semanticLabel: label == null ? 'CiputraCare Doctor' : null,
                    excludeFromSemantics: label != null,
                  ),
                  if (label != null) ...[
                    const SizedBox(width: AppSpacing.s2),
                    Expanded(
                      child: Text(
                        label!,
                        style: context.teks.caption.copyWith(color: c.ink, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ] else
                    const Spacer(),
                  if (onNotifikasi != null) _BellButton(count: badgeCount, onPressed: onNotifikasi!),
                ],
              ),
              const SizedBox(height: AppSpacing.s3),
              Semantics(
                header: true,
                child: Text(title, style: context.teks.display, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: AppSpacing.s05),
                Text(subtitle!, style: context.teks.caption),
              ],
              if (info.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.s3),
                Wrap(
                  spacing: AppSpacing.s4,
                  runSpacing: AppSpacing.s1,
                  children: [for (final i in info) _Keterangan(icon: i.icon, teks: i.teks)],
                ),
              ],
            ],
          ),
        ),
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
    final c = context.warna;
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
                style: IconButton.styleFrom(
                  backgroundColor: c.surfaceRaised,
                  foregroundColor: c.ink,
                  side: BorderSide(color: c.line),
                ),
                icon: Icon(Icons.notifications_none, color: c.ink, size: AppSize.icon),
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
                      color: c.dangerFill,
                      borderRadius: const BorderRadius.all(AppRadius.pill),
                    ),
                    child: Text(
                      count > 9 ? '9+' : '$count',
                      style: context.teks.small.copyWith(color: c.onDanger, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Keterangan di bawah judul: ikon kecil + teks redup, tanpa latar. Dibaca sekilas, bukan tombol.
class _Keterangan extends StatelessWidget {
  const _Keterangan({required this.icon, required this.teks});

  final IconData icon;
  final String teks;

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: AppSize.iconSm, color: c.inkMuted),
        const SizedBox(width: AppSpacing.s1 + AppSpacing.s05),
        Flexible(child: Text(teks, style: context.teks.caption, maxLines: 1, overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}
