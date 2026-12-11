import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../../../data/models/disposisi.dart';
import '../../../data/models/kajian_awal.dart';
import '../../../data/models/pulang.dart';
import '../../../data/providers.dart';

/// Tab "Disposisi": status disposisi dari Medinfras (hanya ditampilkan, diproses di Medinfras), lalu data pulang:
/// rencana pulang, perpindahan, resume medis, ringkasan episode.
class DisposisiTab extends ConsumerWidget {
  const DisposisiTab({super.key, required this.noReg});

  final String noReg;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final disposisi = ref.watch(disposisiProvider(noReg));
    final diagnosa = ref.watch(kajianAwalProvider(noReg)).valueOrNull?.assessment.diagnosa;

    return AsyncBody(
      value: disposisi,
      judulGalat: 'Gagal memuat disposisi',
      onRetry: () => ref.invalidate(disposisiProvider(noReg)),
      builder: (d, diperbarui) =>
          RefreshIndicator(
            onRefresh: () {
              ref.invalidate(pulangProvider(noReg));
              return ref.refresh(disposisiProvider(noReg).future);
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s6),
              children: [
                _KartuStatus(d),
                if (d.catatan != null && d.catatan!.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.s3),
                  _BannerCatatan(d.catatan!),
                ],
                const SizedBox(height: AppSpacing.s6),
                const SectionTitle('Tindak lanjut'),
                const SizedBox(height: AppSpacing.s3),
                _Rincian(
                  isi: [
                    ('Rencana', d.rencana),
                    ('Ruang', d.ruang),
                    ('DPJP', d.dpjp),
                    ('Penjamin', d.penjamin),
                    ('Indikasi rawat', d.indikasi),
                  ],
                ),
                const SizedBox(height: AppSpacing.s6),
                const SectionTitle('Diagnosis kerja · ICD-10'),
                const SizedBox(height: AppSpacing.s3),
                _Diagnosa(diagnosa),
                _BagianPulang(noReg: noReg),
              ],
            ),
          ),
    );
  }
}

class _KartuStatus extends StatelessWidget {
  const _KartuStatus(this.d);

  final Disposisi d;

  @override
  Widget build(BuildContext context) {
    final belum = d.status.toLowerCase().startsWith('belum');
    final warna = context.warna;
    return SurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(
            icon: belum ? Icons.pending_actions_outlined : Icons.task_alt,
            color: belum ? warna.amber : warna.success,
            background: belum ? warna.amberSoft : warna.successSoft,
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Status disposisi', style: context.teks.section),
                Text('Diproses di Medinfras', style: context.teks.small),
                const SizedBox(height: AppSpacing.s2),
                StatusChip(d.status, tone: belum ? ChipTone.warn : ChipTone.success),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Mis. "2 pemeriksaan lab masih diproses" + tautan ke tab Hasil lab.
class _BannerCatatan extends StatelessWidget {
  const _BannerCatatan(this.catatan);

  final String catatan;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      tone: CardTone.warn,
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s2, AppSpacing.s2),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: context.warna.amber, size: AppSize.icon),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Text(catatan, style: context.teks.bodyStrong.copyWith(color: context.warna.amber)),
          ),
          TextButton(
            onPressed: () => DefaultTabController.of(context).animateTo(PasienTab.lab.index),
            child: const Text('Lihat'),
          ),
        ],
      ),
    );
  }
}

/// Rincian tindak lanjut dalam satu kartu: label di kiri, isi di kanan selebar sisa baris
/// (nama ruang / DPJP panjang turun baris utuh, tidak terhimpit kolom sempit).
class _Rincian extends StatelessWidget {
  const _Rincian({required this.isi});

  final List<(String, String?)> isi;

  @override
  Widget build(BuildContext context) {
    return ListCard(
      children: [
        for (final (label, nilai) in isi)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s3),
            child: KeyValueRow(label: label, value: nilai ?? ''),
          ),
      ],
    );
  }
}

class _Diagnosa extends StatelessWidget {
  const _Diagnosa(this.diagnosa);

  final List<Diagnosa>? diagnosa;

  @override
  Widget build(BuildContext context) {
    final d = diagnosa;
    if (d == null) return const Center(child: CircularProgressIndicator());
    return ListCard(
      children: d.isEmpty
          ? [const ListCardItem(title: 'Belum ada diagnosis')]
          : [for (final x in d) ListCardItem(leading: CodeBadge(x.kode), title: x.nama, subtitle: x.tipe)],
    );
  }
}

/// Data dari `GET /pasien/{noReg}/pulang`. Dimuat terpisah: bila gagal, status disposisi di atas tetap tampil.
class _BagianPulang extends ConsumerWidget {
  const _BagianPulang({required this.noReg});

  final String noReg;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pulang = ref.watch(pulangProvider(noReg));
    return switch (pulang) {
      AsyncData(:final value) => _IsiPulang(value),
      AsyncError() => Padding(
        padding: const EdgeInsets.only(top: AppSpacing.s6),
        child: keadaanGalat(
          pulang.error,
          judul: 'Data pulang belum bisa dimuat',
          onRetry: () => ref.invalidate(pulangProvider(noReg)),
        ),
      ),
      _ => const Padding(
        padding: EdgeInsets.only(top: AppSpacing.s6),
        child: Center(child: CircularProgressIndicator()),
      ),
    };
  }
}

class _IsiPulang extends StatelessWidget {
  const _IsiPulang(this.p);

  final DataPulang p;

  @override
  Widget build(BuildContext context) {
    final e = p.episode;
    final resume = p.resume;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (p.rencanaPulang case final r?) ...[
          const SizedBox(height: AppSpacing.s6),
          const SectionTitle('Rencana pulang'),
          const SizedBox(height: AppSpacing.s3),
          _Rincian(isi: [('Tanggal', r.tanggal), if (r.catatan != null) ('Catatan', r.catatan)]),
        ],
        const SizedBox(height: AppSpacing.s6),
        SectionTitle('Perpindahan', trailing: p.transfer.isEmpty ? null : '${p.transfer.length}'),
        const SizedBox(height: AppSpacing.s3),
        ListCard(
          children: p.transfer.isEmpty
              ? const [ListCardItem(title: 'Belum ada perpindahan')]
              : [for (final t in p.transfer) _BarisPerpindahan(t)],
        ),
        if (resume != null && resume.isi.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s6),
          Row(
            children: [
              const Expanded(child: SectionTitle('Resume medis')),
              if (resume.status case final s?) StatusChip(s, tone: s == 'Selesai' ? ChipTone.success : ChipTone.warn),
            ],
          ),
          if (resume.tanggal != null || resume.oleh != null)
            Text([?resume.oleh, ?resume.tanggal].join(' · '), style: context.teks.small),
          const SizedBox(height: AppSpacing.s3),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (i, r) in resume.isi.indexed) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.s3),
                  Text(r.judul, style: context.teks.section),
                  Text(r.teks, style: context.teks.body),
                ],
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.s6),
        SectionTitle('Ringkasan kunjungan', trailing: e.lama),
        const SizedBox(height: AppSpacing.s3),
        _Rincian(
          isi: [
            ('Masuk', e.masuk ?? '–'),
            if (e.keluar != null) ('Keluar', e.keluar),
            if (e.keluhan != null) ('Keluhan', e.keluhan),
            if (e.obat.isNotEmpty) ('Obat', e.obat.join('\n')),
            if (e.order.isNotEmpty) ('Order penunjang', e.order.join('\n')),
          ],
        ),
        if (e.vital.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s6),
          const SectionTitle('Tanda vital selama kunjungan', trailing: 'min–maks · rata-rata'),
          const SizedBox(height: AppSpacing.s3),
          ListCard(
            children: [
              for (final v in e.vital)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s3),
                  child: Row(
                    children: [
                      Expanded(child: Text(v.label, style: context.teks.bodyStrong)),
                      Text(
                        '${v.min}–${v.maks} · ${v.rata}',
                        style: context.teks.data.copyWith(color: context.warna.ink),
                      ),
                      const SizedBox(width: AppSpacing.s2),
                      Text('${v.jumlah}×', style: context.teks.small),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _BarisPerpindahan extends StatelessWidget {
  const _BarisPerpindahan(this.t);

  final Perpindahan t;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(child: Text(t.jenis, style: context.teks.bodyStrong)),
              Text(t.waktu, style: context.teks.small),
            ],
          ),
          Text(t.dari == null ? t.ke : '${t.dari} → ${t.ke}', style: context.teks.body),
          if (t.dokter != null || t.keterangan != null)
            Text([?t.dokter, ?t.keterangan].join(' · '), style: context.teks.small),
        ],
      ),
    );
  }
}
