import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../core/format/tanggal.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/beranda.dart';
import '../../data/models/dokter.dart';
import '../../data/providers.dart';
import '../auth/auth_controller.dart';
import '../notif/notif_providers.dart';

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
          _HeaderBeranda(
            judul: judulSapaan(sekarang, dokter),
            info: infoShift(sekarang, dokter),
            belumDibaca: ref.watch(jumlahBelumDibacaProvider),
          ),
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

class _HeaderBeranda extends StatelessWidget {
  const _HeaderBeranda({required this.judul, required this.info, required this.belumDibaca});
  final String judul;
  final List<HeaderInfo> info;
  final int belumDibaca;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: SafeArea(
        bottom: false,
        child: Padding(
<<<<<<< HEAD
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
=======
          padding: AppSpacing.header,
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/logo_ikon_transparan.png',
                    width: AppSize.logo,
                    height: AppSize.logo,
                    fit: BoxFit.contain,
                    color: Theme.of(context).brightness == Brightness.dark ? warna.brand : null,
                    semanticLabel: 'CiputraCare Doctor',
                  ),
                  const Spacer(),
                  Badge(
                    isLabelVisible: belumDibaca > 0,
                    label: Text(belumDibaca > 99 ? '99+' : '$belumDibaca'),
                    child: IconButton.filledTonal(
                      tooltip: 'Notifikasi',
                      onPressed: () => context.push(Routes.notifikasi),
                      iconSize: 20,
                      constraints: const BoxConstraints.tightFor(
                        width: AppSpacing.minTouch,
                        height: AppSpacing.minTouch,
                      ),
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.notifications_none_rounded),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s3),
              Semantics(
                header: true,
                child: Text(judul, style: context.teks.title, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
              const SizedBox(height: AppSpacing.s1),
              Wrap(
                spacing: AppSpacing.s2,
                runSpacing: AppSpacing.s2,
                children: [
                  for (final item in info)
                    _HeaderInfoField(info: item, isTanggal: item.icon == Icons.calendar_today_outlined),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderInfoField extends StatelessWidget {
  const _HeaderInfoField({required this.info, required this.isTanggal});

  final HeaderInfo info;
  final bool isTanggal;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    final latar = isTanggal ? warna.brandSoft : warna.goldSoft;
    final teks = isTanggal ? warna.brandStrong : warna.goldStrong;
    final garis = isTanggal ? warna.brandPastel : warna.gold.withValues(alpha: 0.6);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s1),
      decoration: BoxDecoration(
        color: latar,
        border: Border.all(color: garis),
        borderRadius: const BorderRadius.all(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(info.icon, size: 14, color: teks),
          const SizedBox(width: AppSpacing.s1),
          Flexible(
            child: Text(
              info.teks,
              style: context.teks.small.copyWith(fontSize: 11, color: teks, fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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

/// Chip header: "Rabu, 28 Okt" · "Shift pagi · 07.00–14.00".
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
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
<<<<<<< HEAD
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
=======
      padding: AppSpacing.tabBody,
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
      children: [
        SectionTitle('Ringkasan hari ini'),
        const SizedBox(height: AppSpacing.s2),
        GridView.count(
          padding: EdgeInsets.zero,
          crossAxisCount: 2,
          crossAxisSpacing: AppSpacing.s2,
          mainAxisSpacing: AppSpacing.s2,
          childAspectRatio: 1.28,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _KartuRingkasan(
              ikon: Icons.people_alt_outlined,
              label: 'Pasien saya',
              angka: '${r.pasienSaya}',
              keterangan: 'dari ${r.pasienIgd} pasien IGD',
              aksen: warna.brand,
              latar: warna.brandSoft,
              progres: _proporsi(r.pasienSaya, r.pasienIgd),
              onTap: () => context.go(Routes.igd),
            ),
            _KartuRingkasan(
              ikon: Icons.science_outlined,
              label: 'Lab selesai',
              angka: '${r.labSelesai}',
              keterangan: totalLab == 0 ? 'Belum ada order lab' : 'dari $totalLab order lab',
              aksen: warna.success,
              latar: warna.successSoft,
              progres: _proporsi(r.labSelesai, totalLab),
              onTap: () => context.go(Routes.lab),
            ),
            _KartuRingkasan(
              ikon: Icons.hourglass_top_rounded,
              label: 'Lab diproses',
              angka: '${r.labDiproses}',
              keterangan: r.labDiproses == 0 ? 'Tidak ada yang menunggu' : 'menunggu hasil',
              aksen: warna.amber,
              latar: warna.amberSoft,
              progres: _proporsi(r.labDiproses, totalLab),
              onTap: () => context.go(Routes.lab),
            ),
            _KartuRingkasan(
              ikon: Icons.notification_important_outlined,
              label: 'Tindak lanjut',
              angka: '${r.perhatian.length}',
              keterangan: r.perhatian.isEmpty ? 'Tidak ada item baru' : 'perlu ditinjau',
              aksen: r.perhatian.isEmpty ? warna.success : warna.danger,
              latar: r.perhatian.isEmpty ? warna.successSoft : warna.dangerSoft,
              onTap: () => context.go(Routes.igd),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s4),
        const SectionTitle('Akses cepat'),
        const SizedBox(height: AppSpacing.s2),
        Wrap(
          spacing: AppSpacing.s2,
          runSpacing: AppSpacing.s1,
          children: [
            ActionChip(
              avatar: Icon(Icons.medical_services_outlined, size: AppSize.iconSm, color: warna.brand),
              label: const Text('Pasien IGD'),
              onPressed: () => context.go(Routes.igd),
              backgroundColor: warna.surfaceRaised,
              side: BorderSide(color: warna.line),
            ),
            ActionChip(
              avatar: Icon(Icons.science_outlined, size: AppSize.iconSm, color: warna.brand),
              label: const Text('Hasil lab'),
              onPressed: () => context.go(Routes.lab),
              backgroundColor: warna.surfaceRaised,
              side: BorderSide(color: warna.line),
            ),
            ActionChip(
              avatar: Icon(Icons.notifications_none_rounded, size: AppSize.iconSm, color: warna.brand),
              label: const Text('Notifikasi'),
              onPressed: () => context.push(Routes.notifikasi),
              backgroundColor: warna.surfaceRaised,
              side: BorderSide(color: warna.line),
            ),
          ],
        ),
        if (r.serahTerima case final serahTerima?) ...[
          const SizedBox(height: AppSpacing.s4),
          _KartuSerahTerima(serahTerima),
        ],
        const SizedBox(height: AppSpacing.s4),
        _HeaderPerhatian(
          jumlah: r.perhatian.length,
          adaKritis: r.perhatian.any((p) => p.jenis == JenisPerhatian.nilaiKritis),
        ),
        const SizedBox(height: AppSpacing.s3),
        if (r.perhatian.isEmpty)
          Container(
            padding: const EdgeInsets.all(AppSpacing.s4),
            decoration: BoxDecoration(
              color: warna.successSoft,
              border: Border.all(color: warna.success.withValues(alpha: 0.3)),
              borderRadius: const BorderRadius.all(AppRadius.lg),
            ),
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
              padding: const EdgeInsets.only(bottom: AppSpacing.s2),
              child: _BarisPerhatian(item),
            ),
        const SizedBox(height: AppSpacing.s2),
        Text('Diperbarui pukul ${formatJam(diperbarui)}', style: context.teks.small, textAlign: TextAlign.end),
      ],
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
    return Material(
      color: warna.surfaceRaised,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(AppRadius.lg),
        side: BorderSide(color: warna.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _IkonKartu(ikon: ikon, aksen: aksen, latar: latar),
                  const SizedBox(width: AppSpacing.s2),
                  Expanded(
                    child: Text(label, style: context.teks.bodyStrong, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  Icon(Icons.chevron_right_rounded, color: warna.inkMuted, size: 16),
                ],
              ),
              const SizedBox(height: AppSpacing.s2),
              Text(angka, style: context.teks.titleLg),
              Text(keterangan, style: context.teks.small, maxLines: 1, overflow: TextOverflow.ellipsis),
              const Spacer(),
              if (progres != null)
                ExcludeSemantics(
                  child: LinearProgressIndicator(
                    value: progres,
                    minHeight: 4,
                    color: aksen,
                    backgroundColor: warna.surfaceSunken,
                    borderRadius: const BorderRadius.all(AppRadius.pill),
                  ),
                )
              else
                const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}

double _proporsi(int angka, int total) => total > 0 ? (angka / total).clamp(0.0, 1.0).toDouble() : 0;

class _IkonKartu extends StatelessWidget {
  const _IkonKartu({required this.ikon, required this.aksen, required this.latar});

  final IconData ikon;
  final Color aksen;
  final Color latar;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(color: latar, borderRadius: const BorderRadius.all(AppRadius.md)),
      child: Icon(ikon, color: aksen, size: 18),
    );
  }
}

class _HeaderPerhatian extends StatelessWidget {
  const _HeaderPerhatian({required this.jumlah, required this.adaKritis});

  final int jumlah;
  final bool adaKritis;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    final aksen = jumlah == 0
        ? warna.inkMuted
        : adaKritis
        ? warna.danger
        : warna.amber;
    final latar = jumlah == 0
        ? warna.surfaceSunken
        : adaKritis
        ? warna.dangerSoft
        : warna.amberSoft;
    return Row(
      children: [
        Expanded(child: Text('Perlu perhatian', style: context.teks.section)),
        Container(
          constraints: const BoxConstraints(minWidth: AppSpacing.minTouch - 8),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s1),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: latar, borderRadius: const BorderRadius.all(AppRadius.pill)),
          child: Text(
            '$jumlah',
            style: context.teks.small.copyWith(color: aksen, fontWeight: FontWeight.w700),
          ),
        ),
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
    final (ikon, aksen, latar, label, tab, kritis) = switch (item.jenis) {
      JenisPerhatian.nilaiKritis => (
        Icons.science_outlined,
        warna.danger,
        warna.dangerSoft,
        'KRITIS',
        PasienTab.lab,
        true,
      ),
      JenisPerhatian.kajianBelumDiisi => (
        Icons.assignment_outlined,
        warna.amber,
        warna.amberSoft,
        'KAJIAN',
        PasienTab.kajian,
        false,
      ),
      JenisPerhatian.cpptBelumDiverifikasi => (
        Icons.fact_check_outlined,
        warna.amber,
        warna.amberSoft,
        'VERIFIKASI',
        PasienTab.catatan,
        false,
      ),
    };
    return Container(
      decoration: BoxDecoration(borderRadius: const BorderRadius.all(AppRadius.lg), boxShadow: AppShadow.card),
      child: Material(
        color: latar,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(AppRadius.lg),
          side: BorderSide(color: aksen.withValues(alpha: 0.45), width: kritis ? AppSize.strokeEmphasis : 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.push(Routes.pasien(item.noReg, tab: tab)),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _IkonKartu(ikon: ikon, aksen: aksen, latar: warna.surfaceRaised),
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
          ),
        ),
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
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [warna.brandSoft, warna.surfaceRaised]),
        border: Border.all(color: warna.brandPastel),
        borderRadius: const BorderRadius.all(AppRadius.lg),
        boxShadow: AppShadow.card,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(color: warna.surfaceRaised, shape: BoxShape.circle),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s2),
              child: Icon(Icons.forum_outlined, color: warna.brand, size: AppSize.iconSm),
            ),
          ),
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
