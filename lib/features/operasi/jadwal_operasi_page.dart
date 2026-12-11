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

/// Jadwal operasi dokter, hari ini sampai 60 hari ke depan, dikelompokkan per tanggal.
class JadwalOperasiPage extends ConsumerWidget {
  const JadwalOperasiPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: context.warna.canvas,
      appBar: const DetailAppBar(title: 'Jadwal operasi'),
      body: AsyncBody(
        value: ref.watch(jadwalOperasiProvider),
        judulGalat: 'Gagal memuat jadwal operasi',
        onRetry: () => ref.invalidate(jadwalOperasiProvider),
        builder: (semua, _) =>
            RefreshIndicator(onRefresh: () => ref.refresh(jadwalOperasiProvider.future), child: _Daftar(semua)),
      ),
    );
  }
}

class _Daftar extends StatelessWidget {
  const _Daftar(this.semua);

  final List<JadwalOperasi> semua;

  @override
  Widget build(BuildContext context) {
    final perTanggal = <String, List<JadwalOperasi>>{};
    for (final j in semua) {
      (perTanggal[j.tanggal ?? ''] ??= []).add(j);
    }
    final cito = semua.where((j) => j.cito).length;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s6),
      children: [
        HeroCard(
          ikon: Icons.medical_services_outlined,
          label: 'Operasi terjadwal',
          angka: '${semua.length}',
          keterangan: cito == 0 ? 'hari ini sampai 60 hari ke depan' : '$cito cito · hari ini sampai 60 hari ke depan',
        ),
        if (semua.isEmpty) ...[
          const SizedBox(height: AppSpacing.s6),
          const EmptyState(icon: Icons.event_available_outlined, title: 'Tidak ada jadwal operasi'),
        ],
        for (final MapEntry(key: tanggal, value: daftar) in perTanggal.entries) ...[
          const SizedBox(height: AppSpacing.s6),
          SectionTitle(tanggal.isEmpty ? 'Tanpa tanggal' : formatTanggalIso(tanggal), trailing: '${daftar.length}'),
          const SizedBox(height: AppSpacing.s3),
          for (final j in daftar)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s3),
              child: KartuOperasi(jadwal: j, onTap: () => context.push(Routes.detailOperasi(j.id))),
            ),
        ],
      ],
    );
  }
}

/// Kartu satu jadwal: jam, kamar, pasien, rencana tindakan, cito, status.
class KartuOperasi extends StatelessWidget {
  const KartuOperasi({super.key, required this.jadwal, this.onTap});

  final JadwalOperasi jadwal;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final j = jadwal;
    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.s3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(j.jam, style: context.teks.data.copyWith(color: context.warna.ink)),
                    const SizedBox(width: AppSpacing.s2),
                    Expanded(child: Text(j.kamar ?? 'Kamar belum ditentukan', style: context.teks.small)),
                  ],
                ),
                const SizedBox(height: AppSpacing.s1),
                Text(j.namaPasien, style: context.teks.title),
                if (j.umur != null) Text(j.umur!, style: context.teks.small),
                if (j.rencanaTindakan case final t?) ...[
                  const SizedBox(height: AppSpacing.s1),
                  Text(t, style: context.teks.body),
                ],
                const SizedBox(height: AppSpacing.s2),
                Wrap(
                  spacing: AppSpacing.s2,
                  runSpacing: AppSpacing.s1,
                  children: [
                    if (j.cito) const StatusChip('CITO', tone: ChipTone.danger),
                    if (j.status case final s?)
                      StatusChip(s, tone: s == 'Selesai' ? ChipTone.success : ChipTone.neutral),
                  ],
                ),
              ],
            ),
          ),
          if (onTap != null) Icon(Icons.chevron_right_rounded, color: context.warna.inkMuted, size: AppSize.icon),
        ],
      ),
    );
  }
}
