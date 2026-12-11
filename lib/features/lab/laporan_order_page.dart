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

/// Laporan satu order lab dari "Order saya": pasien, waktu, pemesan, dan semua baris hasil dengan verifikasinya.
/// Dokter pengorder yang bukan dokter kunjungan / DPJP hanya melihat laporan ini, tidak halaman pasien.
class LaporanOrderPage extends ConsumerWidget {
  const LaporanOrderPage({super.key, required this.noTrx});

  final String noTrx;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final laporan = ref.watch(laporanOrderProvider(noTrx));
    final pasien = laporan.valueOrNull?.pasien;

    return Scaffold(
      backgroundColor: context.warna.canvas,
      appBar: DetailAppBar(
        title: 'Laporan lab',
        tambahan: DetailAppBar.duaBaris(context),
        subtitle: Text.rich(
          TextSpan(
            style: context.teks.caption,
            children: [
              TextSpan(
                text: noTrx,
                style: context.teks.data.copyWith(color: context.warna.inkMuted),
              ),
              if (pasien != null) TextSpan(text: ' · ${pasien.nama}'),
            ],
          ),
        ),
      ),
      body: AsyncBody(
        value: laporan,
        judulGalat: 'Gagal memuat laporan',
        onRetry: () => ref.invalidate(laporanOrderProvider(noTrx)),
        builder: (l, _) =>
            RefreshIndicator(onRefresh: () => ref.refresh(laporanOrderProvider(noTrx).future), child: _Isi(l)),
      ),
      bottomNavigationBar: pasien == null || !pasien.bisaDibuka
          ? null
          : BottomBar(
              secondaryLabel: 'Pasien',
              onSecondary: () => context.push(Routes.pasien(pasien.noReg)),
              primaryLabel: 'Buka hasil lab pasien',
              onPrimary: () => context.push(Routes.pasien(pasien.noReg, tab: PasienTab.lab)),
              primaryFlex: 2,
            ),
    );
  }
}

class _Isi extends StatelessWidget {
  const _Isi(this.data);

  final LaporanOrder data;

  @override
  Widget build(BuildContext context) {
    final l = data.laporan;
    final p = data.pasien;
    final baris = urutBaris(l.baris);
    final luar = baris.where((b) => b.flag != null).length;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s6),
      children: [
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(p.nama, style: context.teks.title),
              Text.rich(
                TextSpan(
                  style: context.teks.small,
                  children: [
                    if (p.noRm case final rm?) ...[
                      TextSpan(
                        text: rm,
                        style: context.teks.data.copyWith(color: context.warna.inkMuted),
                      ),
                      const TextSpan(text: ' · '),
                    ],
                    TextSpan(text: [?p.umur, if (p.lokasi != '–') ?p.lokasi].join(' · ')),
                  ],
                ),
              ),
              if (!p.bisaDibuka) ...[
                const SizedBox(height: AppSpacing.s2),
                Text(
                  'Halaman pasien hanya untuk dokter kunjungan dan DPJP. Anda melihat laporan sebagai pemesan.',
                  style: context.teks.small,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s3),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (label, nilai, data) in [
                ('No. lab', l.noLab, true),
                ('Dipesan', l.jamOrder, false),
                ('Hasil', l.jamHasil, false),
                ('Pemesan', l.pemesan, false),
                ('Catatan', l.catatan, false),
              ])
                if (nilai != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.s2),
                    child: KeyValueRow(label: label, value: nilai, data: data),
                  ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s6),
        SectionTitle(
          'Hasil · ${baris.length}',
          trailing: baris.isEmpty ? null : (luar == 0 ? 'semua dalam rujukan' : '$luar di luar rujukan'),
        ),
        const SizedBox(height: AppSpacing.s3),
        if (baris.isEmpty)
          const EmptyState(icon: Icons.hourglass_top, title: 'Hasil belum keluar')
        else
          ListCard(children: [for (final b in baris) _Baris(b)]),
      ],
    );
  }
}

/// Satu baris hasil + paket, catatan, dan verifikasi di bawahnya.
class _Baris extends StatelessWidget {
  const _Baris(this.b);

  final BarisLaporan b;

  @override
  Widget build(BuildContext context) {
    final keterangan = [?b.paket, ?b.catatan, if (b.verifikasi case final v?) 'Diverifikasi $v'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LabValueRow(
          item: b.pemeriksaan,
          value: b.hasil ?? '–',
          unit: b.satuan ?? '',
          rujukan: b.rujukan ?? '–',
          status: statusDariFlag(b.flag),
        ),
        if (keterangan.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s3),
            child: Text(keterangan.join(' · '), style: context.teks.small),
          ),
      ],
    );
  }
}
