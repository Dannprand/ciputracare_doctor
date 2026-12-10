import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/lab.dart';
import '../../data/providers.dart';
import 'lab_format.dart';
import 'order_card.dart';

/// Detail satu order lab: info pengirim/pemeriksa/sampel, tahap, dan nilai tiap item.
class OrderDetailPage extends ConsumerWidget {
  const OrderDetailPage({super.key, required this.noReg, required this.noTrx});

  final String noReg;
  final String noTrx;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lab = ref.watch(labPasienProvider(noReg));
    final nama = ref.watch(headerPasienProvider(noReg)).valueOrNull?.nama;
    final order = lab.valueOrNull?.order.where((o) => o.noTrx == noTrx).firstOrNull;

    return Scaffold(
      backgroundColor: context.warna.canvas,
      appBar: DetailAppBar(
        title: order?.judul ?? 'Order lab',
        tambahan: DetailAppBar.duaBaris(context),
        subtitle: Text.rich(
          TextSpan(
            style: context.teks.caption,
            children: [
              TextSpan(
                text: noTrx,
                style: context.teks.data.copyWith(color: context.warna.inkMuted),
              ),
              if (nama != null) TextSpan(text: ' · $nama'),
            ],
          ),
        ),
      ),
      body: AsyncBody(
        value: lab,
        judulGalat: 'Gagal memuat order',
        onRetry: () => ref.invalidate(labPasienProvider(noReg)),
        builder: (l, diperbarui) => order == null
            ? const EmptyState(icon: Icons.search_off, title: 'Order tidak ditemukan')
            : RefreshIndicator(
                onRefresh: () => ref.refresh(labPasienProvider(noReg).future),
                child: _Isi(noReg: noReg, order: order, lab: l),
              ),
      ),
      bottomNavigationBar: order == null ? null : _NavBawah(noReg: noReg, order: order),
    );
  }
}

/// PDF (hanya lihat, setelah order selesai) · Lihat semua nilai hari ini.
class _NavBawah extends StatelessWidget {
  const _NavBawah({required this.noReg, required this.order});

  final String noReg;
  final OrderLab order;

  @override
  Widget build(BuildContext context) {
    return BottomBar(
      secondaryLabel: 'PDF',
      onSecondary: order.selesai ? () => context.push(Routes.labPdf(noReg, order.noTrx)) : null,
      primaryLabel: 'Lihat semua nilai',
      onPrimary: () => context.push(Routes.labHariIni(noReg)),
      primaryFlex: 2,
    );
  }
}

class _Isi extends StatelessWidget {
  const _Isi({required this.noReg, required this.order, required this.lab});

  final String noReg;
  final OrderLab order;
  final LabPasien lab;

  @override
  Widget build(BuildContext context) {
    final o = order;
    final hasil = urutHasil(lab.hasil.where((h) => o.item.contains(h.item)));
    final luar = hasil.where((h) => h.diLuarRujukan).length;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s6),
      children: [
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (label, nilai) in [('Pengirim', o.pengirim), ('Pemeriksa', o.pemeriksa), ('Sampel', o.sampel)])
                if (nilai != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.s2),
                    child: KeyValueRow(label: label, value: nilai),
                  ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s5),
        const SectionTitle('Tahap'),
        const SizedBox(height: AppSpacing.s3),
        _Tahapan(order: o),
        const SizedBox(height: AppSpacing.s6),
        SectionTitle(
          'Item pemeriksaan · ${hasil.length}',
          trailing: o.selesai ? (luar == 0 ? 'semua dalam rujukan' : '$luar di luar rujukan') : null,
        ),
        const SizedBox(height: AppSpacing.s3),
        if (hasil.isEmpty)
          EmptyState(
            icon: Icons.hourglass_top,
            title: o.selesai ? 'Belum ada nilai' : 'Hasil belum keluar',
            message: o.selesai ? null : o.status,
          )
        else
          ListCard(
            children: [
              for (final h in hasil)
                LabValueRow(
                  item: h.item,
                  value: h.nilai,
                  unit: h.satuan,
                  rujukan: h.rujukan,
                  sebelumnya: h.sebelumnya,
                  status: statusDariFlag(h.flag),
                  onTap: () => context.push(Routes.labTren(noReg, h.item)),
                ),
            ],
          ),
      ],
    );
  }
}

/// Daftar 4 tahap dengan jam masing-masing.
class _Tahapan extends StatelessWidget {
  const _Tahapan({required this.order});

  final OrderLab order;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TahapBar(order: order),
          const SizedBox(height: AppSpacing.s2),
          // Menurun, satu tahap per baris: nama dan jam tidak berdesakan di layar sempit.
          for (var i = 0; i < OrderLab.jumlahTahap; i++)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.s2),
              child: MergeSemantics(
                child: Row(
                  children: [
                    Icon(
                      i < order.tahap ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                      size: AppSize.iconTileGlyph,
                      color: i < order.tahap ? context.warna.success : context.warna.inkMuted,
                    ),
                    const SizedBox(width: AppSpacing.s3),
                    Expanded(
                      child: Text(
                        OrderLab.namaTahap[i],
                        style: i < order.tahap
                            ? context.teks.bodyStrong
                            : context.teks.body.copyWith(color: context.warna.inkMuted),
                      ),
                    ),
                    Text((i < order.waktu.length ? order.waktu[i] : null) ?? '–', style: context.teks.small),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
