import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../core/format/tanggal.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/operasi.dart';
import '../../data/providers.dart';
import 'jadwal_operasi_page.dart';

/// Rincian satu jadwal operasi: waktu, kamar, tindakan, diagnosa pra-operasi, catatan, dan tim.
class DetailOperasiPage extends ConsumerWidget {
  const DetailOperasiPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(detailOperasiProvider(id));
    final jadwal = detail.valueOrNull?.jadwal;

    return Scaffold(
      backgroundColor: context.warna.canvas,
      appBar: const DetailAppBar(title: 'Rincian operasi'),
      body: AsyncBody(
        value: detail,
        judulGalat: 'Gagal memuat jadwal operasi',
        onRetry: () => ref.invalidate(detailOperasiProvider(id)),
        builder: (d, _) =>
            RefreshIndicator(onRefresh: () => ref.refresh(detailOperasiProvider(id).future), child: _Isi(d)),
      ),
      bottomNavigationBar: jadwal == null || !jadwal.bisaDibuka
          ? null
          : BottomBar(
              secondaryLabel: 'Hasil lab',
              onSecondary: () => context.push(Routes.pasien(jadwal.noReg, tab: PasienTab.lab)),
              primaryLabel: 'Buka halaman pasien',
              onPrimary: () => context.push(Routes.pasien(jadwal.noReg)),
              primaryFlex: 2,
            ),
    );
  }
}

class _Isi extends StatelessWidget {
  const _Isi(this.d);

  final DetailOperasi d;

  @override
  Widget build(BuildContext context) {
    final j = d.jadwal;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s6),
      children: [
        KartuOperasi(jadwal: j),
        const SizedBox(height: AppSpacing.s3),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (label, nilai, data) in [
                ('Tanggal', j.tanggal == null ? null : formatTanggalIso(j.tanggal!), false),
                ('No. RM', j.noRm, true),
                ('No. registrasi', j.noReg.isEmpty ? null : j.noReg, true),
                ('Jenis', j.cito ? 'Cito' : 'Elektif', false),
                ('Diagnosa pra-operasi', d.diagnosaPraOperasi, false),
                ('Catatan', d.catatan, false),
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
        SectionTitle('Tim operasi', trailing: d.tim.isEmpty ? null : '${d.tim.length}'),
        const SizedBox(height: AppSpacing.s3),
        ListCard(
          children: d.tim.isEmpty
              ? const [ListCardItem(title: 'Tim belum dicatat')]
              : [for (final t in d.tim) ListCardItem(title: t.nama, subtitle: t.peran)],
        ),
        if (!j.bisaDibuka) ...[
          const SizedBox(height: AppSpacing.s3),
          Text('Halaman pasien hanya untuk dokter kunjungan dan DPJP.', style: context.teks.small),
        ],
      ],
    );
  }
}
