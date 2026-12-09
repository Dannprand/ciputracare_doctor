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

    final saya = _KartuHero(
      ikon: Icons.people_alt_outlined,
      label: 'Pasien saya',
      angka: '${r.pasienSaya}',
      keterangan: 'dari ${r.pasienIgd} pasien IGD',
      progres: _proporsi(r.pasienSaya, r.pasienIgd),
      onTap: () => context.go(Routes.igd),
    );
    final labSelesai = _KartuRingkasan(
      ikon: Icons.science_outlined,
      label: 'Lab selesai',
      angka: '${r.labSelesai}',
      keterangan: totalLab == 0 ? 'Belum ada order lab' : 'dari $totalLab order lab',
      aksen: warna.success,
      latar: warna.successSoft,
      progres: _proporsi(r.labSelesai, totalLab),
      onTap: () => context.go(Routes.lab),
    );
    final labDiproses = _KartuRingkasan(
      ikon: Icons.hourglass_top_rounded,
      label: 'Lab diproses',
      angka: '${r.labDiproses}',
      keterangan: r.labDiproses == 0 ? 'Tidak ada yang menunggu' : 'menunggu hasil',
      aksen: warna.amber,
      latar: warna.amberSoft,
      progres: _proporsi(r.labDiproses, totalLab),
      onTap: () => context.go(Routes.lab),
    );
    final tindakLanjut = _KartuRingkasan(
      ikon: Icons.notification_important_outlined,
      label: 'Tindak lanjut',
      angka: '${r.perhatian.length}',
      keterangan: r.perhatian.isEmpty ? 'Tidak ada item baru' : 'perlu ditinjau',
      aksen: r.perhatian.isEmpty ? warna.success : warna.danger,
      latar: r.perhatian.isEmpty ? warna.successSoft : warna.dangerSoft,
      onTap: () => context.go(Routes.igd),
    );

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s4, AppSpacing.s6),
      children: [
        const SectionTitle('Ringkasan hari ini'),
        const SizedBox(height: AppSpacing.s3),
        // Satu kartu hero untuk angka utama, lalu kotak statistik. Tinggi mengikuti isi agar utuh saat huruf diperbesar.
        saya,
        const SizedBox(height: AppSpacing.s3),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: labSelesai),
              const SizedBox(width: AppSpacing.s3),
              Expanded(child: labDiproses),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s3),
        IntrinsicHeight(child: tindakLanjut),
        const SizedBox(height: AppSpacing.s6),
        const SectionTitle('Akses cepat'),
        const SizedBox(height: AppSpacing.s3),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _AksesCepat(
                  ikon: Icons.medical_services_outlined,
                  label: 'Pasien IGD',
                  onTap: () => context.go(Routes.igd),
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: _AksesCepat(ikon: Icons.science_outlined, label: 'Hasil lab', onTap: () => context.go(Routes.lab)),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: _AksesCepat(
                  ikon: Icons.notifications_none_rounded,
                  label: 'Notifikasi',
                  onTap: () => context.push(Routes.notifikasi),
                ),
              ),
            ],
          ),
        ),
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

/// Pintasan ke halaman lain: kartu kecil dengan ikon di atas, target sentuh penuh.
class _AksesCepat extends StatelessWidget {
  const _AksesCepat({required this.ikon, required this.label, required this.onTap});

  final IconData ikon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s3),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconTile(icon: ikon, color: warna.brand, background: warna.brandSoft),
          const SizedBox(height: AppSpacing.s2),
          Text(label, style: context.teks.bodyStrong, textAlign: TextAlign.center, maxLines: 2),
        ],
      ),
    );
  }
}

/// Kartu hero: satu angka utama berwarna merek, paling besar di layar.
class _KartuHero extends StatelessWidget {
  const _KartuHero({
    required this.ikon,
    required this.label,
    required this.angka,
    required this.keterangan,
    required this.onTap,
    required this.progres,
  });

  final IconData ikon;
  final String label;
  final String angka;
  final String keterangan;
  final VoidCallback onTap;
  final double progres;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return Semantics(
      button: true,
      child: Material(
        color: warna.brand,
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(AppRadius.xl)),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(ikon, color: warna.onBrand, size: AppSize.icon),
                    const SizedBox(width: AppSpacing.s2),
                    Expanded(
                      child: Text(label, style: context.teks.bodyStrong.copyWith(color: warna.onBrand)),
                    ),
                    Icon(Icons.chevron_right_rounded, color: warna.onBrand, size: AppSize.icon),
                  ],
                ),
                const SizedBox(height: AppSpacing.s3),
                Text(angka, style: context.teks.hero.copyWith(color: warna.onBrand)),
                Text(keterangan, style: context.teks.caption.copyWith(color: warna.onBrand)),
                const SizedBox(height: AppSpacing.s4),
                ExcludeSemantics(
                  child: LinearProgressIndicator(
                    value: progres,
                    minHeight: AppSize.progress,
                    color: warna.onBrand,
                    backgroundColor: warna.onBrand.withValues(alpha: 0.25),
                    borderRadius: const BorderRadius.all(AppRadius.pill),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



class _KartuRingkasan extends StatelessWidget {
  const _KartuRingkasan({
    required this.ikon,
    required this.label,
    required this.angka,
    required this.keterangan,
    required this.aksen,
    required this.latar,
    required this.onTap,
    this.progres,
  });

  final IconData ikon;
  final String label;
  final String angka;
  final String keterangan;
  final Color aksen;
  final Color latar;
  final VoidCallback onTap;
  final double? progres;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconTile(icon: ikon, color: aksen, background: latar),
              const SizedBox(width: AppSpacing.s2),
              Expanded(
                child: Text(label, style: context.teks.bodyStrong, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
              Icon(Icons.chevron_right_rounded, color: warna.inkMuted, size: AppSize.iconSm),
            ],
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(angka, style: context.teks.titleLg),
          Text(keterangan, style: context.teks.small, maxLines: 2, overflow: TextOverflow.ellipsis),
          const Spacer(),
          const SizedBox(height: AppSpacing.s2),
          if (progres != null)
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: progres,
                minHeight: AppSize.progress,
                color: aksen,
                backgroundColor: warna.surfaceSunken,
                borderRadius: const BorderRadius.all(AppRadius.pill),
              ),
            )
          else
            const SizedBox(height: AppSize.progress),
        ],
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
      JenisPerhatian.nilaiKritis => (Icons.science_outlined, 'KRITIS', PasienTab.lab, true),
      JenisPerhatian.kajianBelumDiisi => (Icons.assignment_outlined, 'KAJIAN', PasienTab.kajian, false),
      JenisPerhatian.cpptBelumDiverifikasi => (Icons.fact_check_outlined, 'VERIFIKASI', PasienTab.catatan, false),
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
