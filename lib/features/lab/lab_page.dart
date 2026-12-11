import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../app/tab_page_header.dart';
import '../../core/format/tanggal.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/lab.dart';
import '../../data/providers.dart';

enum _Filter { semua, perhatian, diproses }

/// Tab Lab: "Hasil masuk" (hasil lab terbaru pasien IGD dokter) atau "Order saya" (order yang dipesan dokter,
/// termasuk pasien yang bukan pasien DPJP-nya).
class LabPage extends ConsumerStatefulWidget {
  const LabPage({super.key});

  @override
  ConsumerState<LabPage> createState() => _LabPageState();
}

class _LabPageState extends ConsumerState<LabPage> {
  _Filter _filter = _Filter.semua;
  bool _orderSaya = false;
  DateTime _diperbarui = DateTime.now();

  @override
  Widget build(BuildContext context) {
    ref.listen(labMasukProvider, (_, next) {
      if (next.hasValue) setState(() => _diperbarui = DateTime.now());
    });

    return Scaffold(
      backgroundColor: context.warna.canvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _orderSaya
              ? const TabPageHeader(title: 'Order lab saya', subtitle: 'Dipesan Anda · 7 hari terakhir')
              : TabPageHeader(
                  title: 'Hasil lab masuk',
                  subtitle: 'Pasien IGD Anda · diperbarui ${formatJam(_diperbarui)}',
                ),
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s4, 0),
            child: SegmentedTabs(
              segmen: const [(label: 'Hasil masuk', count: null), (label: 'Order saya', count: null)],
              selected: _orderSaya ? 1 : 0,
              onChanged: (i) => setState(() => _orderSaya = i == 1),
            ),
          ),
          Expanded(child: _orderSaya ? const _OrderSaya() : _masuk()),
        ],
      ),
    );
  }

  Widget _masuk() => AsyncBody(
    value: ref.watch(labMasukProvider),
    judulGalat: 'Gagal memuat hasil lab',
    onRetry: () => ref.invalidate(labMasukProvider),
    builder: (semua, diperbarui) =>
        RefreshIndicator(onRefresh: () => ref.refresh(labMasukProvider.future), child: _daftar(semua)),
  );

  Widget _daftar(List<LabMasuk> semua) {
    bool cocok(LabMasuk m, _Filter f) => switch (f) {
      _Filter.semua => true,
      _Filter.perhatian => m.perluPerhatian,
      _Filter.diproses => m.status == StatusLabMasuk.diproses,
    };
    final tampil = semua.where((m) => cocok(m, _filter)).toList();
    const label = {_Filter.semua: 'Semua', _Filter.perhatian: 'Perlu perhatian', _Filter.diproses: 'Diproses'};

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s3, AppSpacing.s4, AppSpacing.s6),
      children: [
        HeroCard(
          ikon: Icons.science_outlined,
          label: 'Perlu ditinjau',
          angka: '${semua.where((m) => m.perluPerhatian).length}',
          keterangan: 'dari ${semua.length} hasil lab masuk',
          progres: semua.isEmpty ? 0 : semua.where((m) => m.perluPerhatian).length / semua.length,
        ),
        const SizedBox(height: AppSpacing.s3),
        Wrap(
          spacing: AppSpacing.s2,
          runSpacing: AppSpacing.s2,
          children: [
            for (final f in _Filter.values)
              FilterPill(
                label: label[f]!,
                count: semua.where((m) => cocok(m, f)).length,
                selected: _filter == f,
                onTap: () => setState(() => _filter = f),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.s6),
        const SectionTitle('Hasil terbaru'),
        const SizedBox(height: AppSpacing.s3),
        if (tampil.isEmpty)
          const EmptyState(icon: Icons.science_outlined, title: 'Tidak ada hasil lab')
        else
          for (final m in tampil)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s3),
              child: _KartuLab(
                nama: m.nama,
                kanan: '${m.bed} · ${m.jam}',
                pemeriksaan: m.pemeriksaan,
                ringkasan: m.ringkasan,
                status: m.status,
                onTap: () => context.push(Routes.pasien(m.noReg, tab: PasienTab.lab)),
              ),
            ),
      ],
    );
  }
}

/// Order lab yang dipesan dokter. Ketuk → laporan order (bisa dibuka walau bukan pasien DPJP-nya).
class _OrderSaya extends ConsumerWidget {
  const _OrderSaya();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncBody(
      value: ref.watch(orderSayaProvider),
      judulGalat: 'Gagal memuat order lab',
      onRetry: () => ref.invalidate(orderSayaProvider),
      builder: (semua, _) {
        final perhatian = semua.where((o) => o.status == StatusLabMasuk.kritis || o.status == StatusLabMasuk.abnormal);
        return RefreshIndicator(
          onRefresh: () => ref.refresh(orderSayaProvider.future),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s3, AppSpacing.s4, AppSpacing.s6),
            children: [
              HeroCard(
                ikon: Icons.assignment_outlined,
                label: 'Perlu ditinjau',
                angka: '${perhatian.length}',
                keterangan: 'dari ${semua.length} order Anda',
                progres: semua.isEmpty ? 0 : perhatian.length / semua.length,
              ),
              const SizedBox(height: AppSpacing.s6),
              const SectionTitle('Order terbaru'),
              const SizedBox(height: AppSpacing.s3),
              if (semua.isEmpty)
                const EmptyState(icon: Icons.assignment_outlined, title: 'Belum ada order lab dalam 7 hari terakhir')
              else
                for (final o in semua)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.s3),
                    child: _KartuLab(
                      nama: o.nama,
                      kanan: [if (o.tanggal case final t?) formatTanggalIso(t, tahun: false), o.jam].join(' · '),
                      lokasi: o.lokasi,
                      pemeriksaan: o.pemeriksaan,
                      ringkasan: o.ringkasan,
                      status: o.status,
                      onTap: () => context.push(Routes.laporanLab(o.noTrx)),
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }
}

class _KartuLab extends StatelessWidget {
  const _KartuLab({
    required this.nama,
    required this.kanan,
    required this.pemeriksaan,
    required this.ringkasan,
    required this.status,
    required this.onTap,
    this.lokasi,
  });

  final String nama;

  /// Pojok kanan atas: bed/tanggal dan jam.
  final String kanan;
  final String? lokasi;
  final String pemeriksaan;
  final String ringkasan;
  final StatusLabMasuk status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    final kritisBaru = status == StatusLabMasuk.kritis;
    final warnaRingkas = switch (status) {
      StatusLabMasuk.kritis || StatusLabMasuk.abnormal => warna.danger,
      StatusLabMasuk.diproses => warna.amber,
      StatusLabMasuk.normal => warna.success,
    };
    final inisial = nama.split(' ').where((k) => k.isNotEmpty).take(2).map((k) => k[0].toUpperCase()).join();

    return SurfaceCard(
      onTap: onTap,
      tone: kritisBaru ? CardTone.danger : CardTone.plain,
      tegas: kritisBaru,
      padding: const EdgeInsets.all(AppSpacing.s3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: CircleAvatar(
              radius: AppSize.avatar / 2,
              backgroundColor: warna.surfaceSunken,
              child: Text(
                inisial,
                style: context.teks.caption.copyWith(color: warna.ink, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(child: Text(nama, style: context.teks.bodyStrong)),
                    Text(kanan, style: context.teks.small),
                  ],
                ),
                if (lokasi case final l? when l != '–') Text(l, style: context.teks.small),
                if (pemeriksaan.isNotEmpty) Text(pemeriksaan, style: context.teks.caption),
                const SizedBox(height: AppSpacing.s1),
                Text(
                  ringkasan,
                  style: context.teks.caption.copyWith(color: warnaRingkas, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s2),
          Icon(Icons.chevron_right_rounded, color: warna.inkMuted, size: AppSize.iconSm),
        ],
      ),
    );
  }
}
