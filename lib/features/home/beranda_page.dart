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
import '../../core/widgets/app_background.dart';
import '../../data/models/beranda.dart';
import '../../data/models/dokter.dart';
import '../../data/providers.dart';
import '../auth/auth_controller.dart';
import '../notif/notif_providers.dart';

/// Beranda: hal yang perlu perhatian, angka pasien & hasil lab, serah terima.
class BerandaPage extends ConsumerWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dokter = ref.watch(authControllerProvider).dokter ?? ref.watch(dokterProvider).valueOrNull;
    final ringkasan = ref.watch(ringkasanBerandaProvider);
    final sekarang = DateTime.now();

    return Scaffold(
      backgroundColor: context.warna.surfaceRaised,
      body: AppBackground(
        child: Column(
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
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 20, 28, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/images/logo_ikon_transparan.png',
                    width: 44,
                    height: 44,
                    fit: BoxFit.contain,
                    color: Theme.of(context).brightness == Brightness.dark ? context.warna.brand : null,
                    semanticLabel: 'CiputraCare Doctor',
                  ),
                  Badge(
                    isLabelVisible: belumDibaca > 0,
                    label: Text(
                      belumDibaca > 99 ? '99+' : '$belumDibaca',
                      style: context.teks.small.copyWith(color: Theme.of(context).colorScheme.onError),
                    ),
                    child: IconButton.filledTonal(
                      tooltip: 'Notifikasi',
                      onPressed: () => context.push(Routes.notifikasi),
                      icon: const Icon(Icons.notifications_none_rounded),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s3),
              Semantics(
                header: true,
                child: Text(judul, style: context.teks.title, textAlign: TextAlign.left),
              ),
              const SizedBox(height: AppSpacing.s1),
              Text(
                info.map((item) => item.teks).join(' · '),
                style: context.teks.small,
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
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

/// "Pagi 07–14" → "Shift pagi · 07.00–14.00" (penulisan jam Indonesia). Bentuk lain ditampilkan apa adanya.
String formatShift(String shift) {
  final m = RegExp(r'^(\S+)\s+(\d{1,2})(?:[.:](\d{2}))?\s*[–-]\s*(\d{1,2})(?:[.:](\d{2}))?$').firstMatch(shift.trim());
  if (m == null) return 'Shift ${shift[0].toLowerCase()}${shift.substring(1)}';
  String jam(String h, String? mnt) => '${h.padLeft(2, '0')}.${mnt ?? '00'}';
  return 'Shift ${m[1]!.toLowerCase()} · ${jam(m[2]!, m[3])}–${jam(m[4]!, m[5])}';
}

class _Isi extends StatelessWidget {
  const _Isi({required this.ringkasan, required this.diperbarui});

  final RingkasanBeranda ringkasan;
  final DateTime diperbarui;

  @override
  Widget build(BuildContext context) {
    final r = ringkasan;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 40),
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _KartuAngka(
                  ikon: Icons.monitor_heart_outlined,
                  label: 'Pasien IGD saya',
                  angka: r.pasienSaya,
                  total: r.pasienIgd,
                  keterangan: 'Dari ${r.pasienIgd} pasien',
                  onTap: () => context.go(Routes.igd),
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: _KartuAngka(
                  ikon: Icons.science_outlined,
                  label: 'Hasil lab baru',
                  angka: r.labSelesai,
                  total: r.labSelesai + r.labDiproses,
                  onTap: () => context.go(Routes.lab),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s3),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _KartuAngka(
                  ikon: Icons.groups_outlined,
                  label: 'Total pasien IGD',
                  angka: r.pasienIgd,
                  total: r.pasienIgd,
                  onTap: () => context.go(Routes.igd),
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: _KartuAngka(
                  ikon: Icons.hourglass_top_rounded,
                  label: 'Lab diproses',
                  angka: r.labDiproses,
                  total: r.labSelesai + r.labDiproses,
                  onTap: () => context.go(Routes.lab),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s5),
        Semantics(header: true, child: Text('Perlu perhatian', style: context.teks.section)),
        const SizedBox(height: AppSpacing.s3),
        if (r.perhatian.isEmpty)
          const ListCard(children: [ListCardItem(title: 'Tidak ada yang perlu perhatian')])
        else
          LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(bottom: AppSpacing.s2),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < r.perhatian.length; i++) ...[
                      if (i > 0) const SizedBox(width: AppSpacing.s2),
                      SizedBox(
                        width: r.perhatian.length == 1
                            ? constraints.maxWidth
                            : (constraints.maxWidth * 0.82).clamp(0.0, 300.0),
                        child: _KartuPerhatian(r.perhatian[i]),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        if (r.serahTerima != null) ...[const SizedBox(height: AppSpacing.s5), _KartuSerahTerima(r.serahTerima!)],
        const SizedBox(height: AppSpacing.s4),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(Icons.schedule_outlined, size: 14, color: context.warna.inkMuted),
            const SizedBox(width: AppSpacing.s1),
            Flexible(child: Text('Beranda diperbarui pukul ${formatJam(diperbarui)}', style: context.teks.small)),
          ],
        ),
      ],
    );
  }
}

class _KartuPerhatian extends StatelessWidget {
  const _KartuPerhatian(this.item);

  final ItemPerhatian item;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    final (ikon, aksen, latar, tab) = switch (item.jenis) {
      JenisPerhatian.nilaiKritis => (Icons.science_outlined, warna.danger, warna.dangerSoft, PasienTab.lab),
      JenisPerhatian.kajianBelumDiisi => (Icons.assignment_outlined, warna.amber, warna.amberSoft, PasienTab.kajian),
      JenisPerhatian.cpptBelumDiverifikasi => (
        Icons.fact_check_outlined,
        warna.amber,
        warna.amberSoft,
        PasienTab.catatan,
      ),
    };
    return Material(
      color: latar,
      elevation: 2,
      shadowColor: warna.chromeStrong.withValues(alpha: 0.24),
      borderRadius: const BorderRadius.all(AppRadius.lg),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(Routes.pasien(item.noReg, tab: tab)),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(ikon, color: aksen, size: AppSize.icon),
                  Icon(Icons.arrow_forward_rounded, size: AppSize.iconSm, color: warna.inkMuted),
                ],
              ),
              const SizedBox(height: AppSpacing.s2),
              Text(item.judul, style: context.teks.bodyStrong),
              const SizedBox(height: AppSpacing.s1),
              Text(item.keterangan, style: context.teks.small, maxLines: 2, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ),
    );
  }
}

class _KartuAngka extends StatelessWidget {
  const _KartuAngka({
    required this.ikon,
    required this.label,
    required this.angka,
    required this.total,
    this.keterangan,
    required this.onTap,
  });

  final IconData ikon;
  final String label;
  final int angka;
  final int total;
  final String? keterangan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.warna.surfaceRaised,
      elevation: 2,
      shadowColor: context.warna.chromeStrong.withValues(alpha: 0.24),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(AppRadius.lg),
        side: BorderSide(color: context.warna.line),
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
                  _GrafikRingkasan(ikon: ikon, angka: angka, total: total),
                  const SizedBox(width: AppSpacing.s2),
                  Expanded(child: Text('$angka', style: context.teks.titleLg)),
                  const Icon(Icons.chevron_right_rounded, size: AppSize.iconSm),
                ],
              ),
              const SizedBox(height: AppSpacing.s2),
              Text(label, style: context.teks.bodyStrong),
              if (keterangan case final teks?) ...[
                const SizedBox(height: AppSpacing.s1),
                Text(teks, style: context.teks.small),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GrafikRingkasan extends StatelessWidget {
  const _GrafikRingkasan({required this.ikon, required this.angka, required this.total});

  final IconData ikon;
  final int angka;
  final int total;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    final rasio = total > 0 ? (angka / total).clamp(0.0, 1.0).toDouble() : 0.0;
    final kurangiGerakan = MediaQuery.disableAnimationsOf(context);
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: 40,
        child: Stack(
          fit: StackFit.expand,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: kurangiGerakan ? rasio : 0.0, end: rasio),
              duration: kurangiGerakan ? Duration.zero : const Duration(milliseconds: 650),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) => CircularProgressIndicator(
                value: value,
                strokeWidth: 4,
                strokeCap: StrokeCap.round,
                color: warna.brand,
                backgroundColor: warna.brandSoft,
              ),
            ),
            Icon(ikon, color: warna.brand, size: AppSize.iconSm),
          ],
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
