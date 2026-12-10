import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/icon_tile.dart';
import '../../core/widgets/status_chip.dart';
import '../../core/widgets/surface_card.dart';
import '../../data/models/lab.dart';
import 'lab_format.dart';

/// Kartu satu order lab: judul, status, No. transaksi, garis 4 tahap.
class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order, this.onTap});

  final OrderLab order;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final o = order;
    return SurfaceCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconTile(
                icon: Icons.science_outlined,
                color: o.selesai ? context.warna.success : context.warna.brand,
                background: o.selesai ? context.warna.successSoft : context.warna.brandSoft,
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(o.judul, style: context.teks.bodyStrong),
                    Text(
                      o.status,
                      style: context.teks.caption.copyWith(
                        color: warnaStatusOrder(o, context.warna),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s1),
                    Wrap(
                      spacing: AppSpacing.s2,
                      runSpacing: AppSpacing.s1,
                      children: [
                        Text(o.noTrx, style: context.teks.data.copyWith(color: context.warna.inkMuted)),
                        if (o.cito) const StatusChip('CITO', tone: ChipTone.danger),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),
          TahapBar(order: o),
          const SizedBox(height: AppSpacing.s2),
          Text(keteranganTahap(o), style: context.teks.small),
        ],
      ),
    );
  }
}

/// Garis 4 tahap: dipesan → sampel → diproses → selesai.
class TahapBar extends StatelessWidget {
  const TahapBar({super.key, required this.order});

  final OrderLab order;

  @override
  Widget build(BuildContext context) {
    final warna = order.selesai ? context.warna.success : context.warna.brand;
    return Semantics(
      label: 'Tahap ${order.tahap} dari ${OrderLab.jumlahTahap}',
      excludeSemantics: true,
      child: Row(
        children: [
          for (var i = 0; i < OrderLab.jumlahTahap; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.s05),
            Expanded(
              child: Container(
                height: AppSize.progress,
                decoration: BoxDecoration(
                  color: i < order.tahap ? warna : context.warna.line,
                  borderRadius: const BorderRadius.all(AppRadius.pill),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
