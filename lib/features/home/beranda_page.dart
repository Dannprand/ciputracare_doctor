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
import '../../data/models/beranda.dart';
import '../../data/models/dokter.dart';
import '../../data/providers.dart';
import '../auth/auth_controller.dart';

export '../../core/format/tanggal.dart' show formatShift;

/// Beranda: hal yang perlu perhatian, angka pasien & hasil lab, serah terima.
class BerandaPage extends ConsumerWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dokter = ref.watch(authControllerProvider).dokter ?? ref.watch(dokterProvider).valueOrNull;
    final ringkasan = ref.watch(ringkasanBerandaProvider);
    final sekarang = DateTime.now();

    return Scaffold(
      backgroundColor: context.warna.canvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TabPageHeader(title: judulSapaan(sekarang, dokter), info: infoShift(sekarang, dokter)),
          Expanded(
            child: AsyncBody(
              value: ringkasan,
              judulGalat: 'Gagal memuat beranda',
              onRetry: () => ref.invalidate(ringkasanBerandaProvider),
              builder: (r, diperbarui) => RefreshIndicator(
                onRefresh: () => ref.refresh(ringkasanBerandaProvider.future),
                child: _Isi(ringkasan: r, diperbarui: diperbarui),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String judulSapaan(DateTime t, Dokter? dokter) {
  final sapa = switch (t.hour) {
    >= 4 && < 11 => 'Selamat pagi',
    >= 11 && < 15 => 'Selamat siang',
    >= 15 && < 18 => 'Selamat sore',
    _ => 'Selamat malam',
  };
  if (dokter == null) return sapa;
  final kata = dokter.nama.split(' ');
  final nama = kata.length > 2 ? kata.take(2).join(' ') : dokter.nama;
  return '$sapa, $nama';
}

/// Keterangan header: "Rabu, 28 Okt" · "Shift pagi · 07.00–14.00".
List<HeaderInfo> infoShift(DateTime t, Dokter? dokter) {
  final shift = dokter?.shift;
  return [
    (icon: Icons.calendar_today_outlined, teks: formatHariTanggal(t)),
    if (shift != null && shift.isNotEmpty) (icon: Icons.schedule, teks: formatShift(shift)),
  ];
}

class _Isi extends StatelessWidget {
  const _Isi({required this.ringkasan, required this.diperbarui});

  final RingkasanBeranda ringkasan;
  final DateTime diperbarui;

  @override
  Widget build(BuildContext context) {
    final r = ringkasan;
    final totalLab = r.labSelesai + r.labDiproses;
    final warna = context.warna;

    final saya = HeroCard(
      ikon: Icons.people_alt_outlined,
      label: 'Pasien saya',
      angka: '${r.pasienSaya}',
      keterangan: 'dari ${r.pasienIgd} pasien IGD',
      progres: _proporsi(r.pasienSaya, r.pasienIgd),
      onTap: () => context.go(Routes.igd),
    );
    // Console: tiga angka pendukung dipotong dari satu panel dengan sekat 1px, bukan tiga kartu terpisah.
    final panel = _PanelRingkasan(
      sel: [
        (
          label: 'Lab selesai',
          angka: '${r.labSelesai}',
          keterangan: totalLab == 0 ? 'belum ada order' : 'dari $totalLab order',
          warna: warna.ink,
          onTap: () => context.go(Routes.lab),
        ),
        (
          label: 'Lab diproses',
          angka: '${r.labDiproses}',
          keterangan: r.labDiproses == 0 ? 'tidak ada' : 'menunggu hasil',
          warna: r.labDiproses == 0 ? warna.ink : warna.amber,
          onTap: () => context.go(Routes.lab),
        ),
        (
          label: 'Tindak lanjut',
          angka: '${r.perhatian.length}',
          keterangan: r.perhatian.isEmpty ? 'tidak ada' : 'perlu ditinjau',
          warna: r.perhatian.isEmpty ? warna.ink : warna.danger,
          onTap: () => context.go(Routes.igd),
        ),
      ],
    );

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s4, AppSpacing.s6),
      children: [
        // Satu bacaan utama, lalu panel angka pendukung.
        saya,
        const SizedBox(height: AppSpacing.s3),
        panel,
        if (r.serahTerima case final serahTerima?) ...[
          const SizedBox(height: AppSpacing.s6),
          _KartuSerahTerima(serahTerima),
        ],
        const SizedBox(height: AppSpacing.s6),
        _HeaderPerhatian(
          jumlah: r.perhatian.length,
          adaKritis: r.perhatian.any((p) => p.jenis == JenisPerhatian.nilaiKritis),
        ),
        const SizedBox(height: AppSpacing.s3),
        if (r.perhatian.isEmpty)
          SurfaceCard(
            tone: CardTone.success,
            child: Row(
              children: [
                Icon(Icons.check_circle_outline_rounded, color: warna.success),
                const SizedBox(width: AppSpacing.s3),
                Expanded(child: Text('Tidak ada informasi yang perlu ditinjau', style: context.teks.bodyStrong)),
              ],
            ),
          )
        else
          for (final item in r.perhatian)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s3),
              child: _BarisPerhatian(item),
            ),
        const SizedBox(height: AppSpacing.s2),
        Text('Diperbarui pukul ${formatJam(diperbarui)}', style: context.teks.small, textAlign: TextAlign.end),
      ],
    );
  }
}

double _proporsi(int angka, int total) => total > 0 ? (angka / total).clamp(0.0, 1.0).toDouble() : 0;

typedef _Sel = ({String label, String angka, String keterangan, Color warna, VoidCallback onTap});

/// Panel bersekat: satu permukaan bergaris tipis, tiap sel bisa diketuk.
class _PanelRingkasan extends StatelessWidget {
  const _PanelRingkasan({required this.sel});

  final List<_Sel> sel;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return Material(
      color: warna.surfaceRaised,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(AppRadius.lg),
        side: BorderSide(color: warna.line, width: AppSize.strokeThin),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, s) in sel.indexed) ...[
              if (i > 0) VerticalDivider(width: AppSize.strokeThin, thickness: AppSize.strokeThin, color: warna.line),
              Expanded(
                child: Semantics(
                  button: true,
                  label: '${s.label}: ${s.angka}, ${s.keterangan}',
                  excludeSemantics: true,
                  child: InkWell(
                    onTap: s.onTap,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.s3),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.label, style: context.teks.caption),
                          const SizedBox(height: AppSpacing.s1),
                          Text(s.angka, style: context.teks.titleLg.copyWith(color: s.warna)),
                          Text(s.keterangan, style: context.teks.small),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
class _HeaderPerhatian extends StatelessWidget {
  const _HeaderPerhatian({required this.jumlah, required this.adaKritis});

  final int jumlah;
  final bool adaKritis;

  @override
  Widget build(BuildContext context) {
    final nada = jumlah == 0
        ? ChipTone.neutral
        : adaKritis
        ? ChipTone.danger
        : ChipTone.warn;
    return Row(
      children: [
        const Expanded(child: SectionTitle('Perlu perhatian')),
        StatusChip('$jumlah', tone: nada),
      ],
    );
  }
}

class _BarisPerhatian extends StatelessWidget {
  const _BarisPerhatian(this.item);

  final ItemPerhatian item;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    final (ikon, label, tab, kritis) = switch (item.jenis) {
      JenisPerhatian.nilaiKritis => (Icons.science_outlined, 'Kritis', PasienTab.lab, true),
      JenisPerhatian.kajianBelumDiisi => (Icons.assignment_outlined, 'Kajian', PasienTab.kajian, false),
      JenisPerhatian.cpptBelumDiverifikasi => (Icons.fact_check_outlined, 'Verifikasi', PasienTab.catatan, false),
    };
    final aksen = kritis ? warna.danger : warna.amber;
    return SurfaceCard(
      tone: kritis ? CardTone.danger : CardTone.warn,
      tegas: kritis,
      padding: const EdgeInsets.all(AppSpacing.s3),
      onTap: () => context.push(Routes.pasien(item.noReg, tab: tab)),
      child: Row(
        children: [
          IconTile(icon: ikon, color: aksen, background: warna.surfaceRaised),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StatusChip(
                  label,
                  tone: kritis ? ChipTone.danger : ChipTone.warn,
                  icon: kritis ? Icons.priority_high_rounded : Icons.schedule_rounded,
                  filled: kritis,
                ),
                const SizedBox(height: AppSpacing.s1),
                Text(item.judul, style: context.teks.bodyStrong),
                Text(item.keterangan, style: context.teks.small),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s2),
          Icon(Icons.chevron_right_rounded, color: aksen, size: AppSize.iconSm),
        ],
      ),
    );
  }
}

class _KartuSerahTerima extends StatelessWidget {
  const _KartuSerahTerima(this.serahTerima);

  final SerahTerima serahTerima;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return SurfaceCard(
      tone: CardTone.info,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(icon: Icons.forum_outlined, color: warna.brand, background: warna.surfaceRaised),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ['Serah terima', if (serahTerima.dari.isNotEmpty) serahTerima.dari].join(' · '),
                  style: context.teks.bodyStrong,
                ),
                const SizedBox(height: AppSpacing.s1),
                Text(serahTerima.isi, style: context.teks.small),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
