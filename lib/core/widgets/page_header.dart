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
