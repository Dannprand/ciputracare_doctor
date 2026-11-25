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
      value: SystemUiOverlayStyle.light,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [warna.chrome, warna.chromeStrong],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -74,
              top: -100,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: warna.onChrome.withValues(alpha: 0.07), width: 34),
                ),
              ),
            ),
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 38),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          'assets/images/White Medical Wave Logo.png',
                          width: 40,
                          height: 36,
                          fit: BoxFit.contain,
                          semanticLabel: 'CiputraCare Doctor',
                        ),
                        Badge(
                          isLabelVisible: belumDibaca > 0,
                          label: Text(belumDibaca > 99 ? '99+' : '$belumDibaca'),
                          child: IconButton(
                            tooltip: 'Notifikasi',
                            style: IconButton.styleFrom(
                              backgroundColor: warna.onChrome.withValues(alpha: 0.12),
                              foregroundColor: warna.onChrome,
                            ),
                            onPressed: () => context.push(Routes.notifikasi),
                            icon: const Icon(Icons.notifications_none_rounded),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s6),
                    Semantics(
                      header: true,
                      child: Text(judul, style: context.teks.display.copyWith(color: warna.onChrome)),
                    ),
                    const SizedBox(height: AppSpacing.s2),
                    Wrap(
                      spacing: AppSpacing.s4,
                      runSpacing: AppSpacing.s1,
                      children: [
                        for (final detail in info)
                          Text(detail.teks, style: context.teks.caption.copyWith(color: warna.onBrandMuted)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Panel isi melengkung ke atas, masuk ke area biru.
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 20,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: warna.canvas,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Selamat pagi, dr. Andreas" (nama depan saja).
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

/// Chip header: "Rabu, 28 Okt" Â· "Shift pagi Â· 07.00â€“14.00".
List<HeaderInfo> infoShift(DateTime t, Dokter? dokter) {
  final shift = dokter?.shift;
  return [
    (icon: Icons.calendar_today_outlined, teks: formatHariTanggal(t)),
    if (shift != null && shift.isNotEmpty) (icon: Icons.schedule, teks: formatShift(shift)),
  ];
}

/// "Pagi 07â€“14" â†’ "Shift pagi Â· 07.00â€“14.00" (penulisan jam Indonesia). Bentuk lain ditampilkan apa adanya.
String formatShift(String shift) {
  final m = RegExp(
    r'^(\S+)\s+(\d{1,2})(?:[.:](\d{2}))?\s*[â€“-]\s*(\d{1,2})(?:[.:](\d{2}))?$',
  ).firstMatch(shift.trim());
  if (m == null) return 'Shift ${shift[0].toLowerCase()}${shift.substring(1)}';
  String jam(String h, String? mnt) => '${h.padLeft(2, '0')}.${mnt ?? '00'}';
  return 'Shift ${m[1]!.toLowerCase()} Â· ${jam(m[2]!, m[3])}â€“${jam(m[4]!, m[5])}';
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
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s5),
      children: [
        const SectionTitle('Ringkasan'),
        const SizedBox(height: AppSpacing.s3),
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
                  keterangan: 'dari ${r.pasienIgd} pasien di IGD',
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
                  keterangan: r.labDiproses == 0 ? 'semua selesai' : '${r.labDiproses} masih diproses',
                  onTap: () => context.go(Routes.lab),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s5),
        const SectionTitle('Perlu perhatian'),
        const SizedBox(height: AppSpacing.s3),
        ListCard(
          children: r.perhatian.isEmpty
              ? [const ListCardItem(title: 'Tidak ada yang perlu perhatian')]
              : [for (final item in r.perhatian) _ItemPerhatianRow(item)],
        ),
        if (r.serahTerima != null) ...[const SizedBox(height: AppSpacing.s6), _KartuSerahTerima(r.serahTerima!)],
        const SizedBox(height: AppSpacing.s5),
        Text('Diperbarui ${formatJam(diperbarui)}', style: context.teks.small, textAlign: TextAlign.center),
      ],
    );
  }
}

class _ItemPerhatianRow extends StatelessWidget {
  const _ItemPerhatianRow(this.item);

  final ItemPerhatian item;

  @override
  Widget build(BuildContext context) {
    final (tone, tab) = switch (item.jenis) {
      JenisPerhatian.nilaiKritis => (ChipTone.danger, PasienTab.lab),
      JenisPerhatian.kajianBelumDiisi => (ChipTone.warn, PasienTab.kajian),
      JenisPerhatian.cpptBelumDiverifikasi => (ChipTone.warn, PasienTab.catatan),
    };
    return ListCardItem(
      leading: StatusDot(tone: tone),
      title: item.judul,
      subtitle: item.keterangan,
      onTap: () => context.push(Routes.pasien(item.noReg, tab: tab)),
    );
  }
}

class _KartuAngka extends StatelessWidget {
  const _KartuAngka({
    required this.ikon,
    required this.label,
    required this.angka,
    required this.total,
    required this.keterangan,
    required this.onTap,
  });

  final IconData ikon;
  final String label;
  final int angka;
  final int total;
  final String keterangan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.warna.surfaceRaised,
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
                  Expanded(child: Text('$angka', style: context.teks.display)),
                  Icon(Icons.chevron_right_rounded, size: AppSize.iconSm, color: context.warna.inkMuted),
                ],
              ),
              const SizedBox(height: AppSpacing.s2),
              Text(label, style: context.teks.bodyStrong),
              const SizedBox(height: AppSpacing.s1),
              Text(keterangan, style: context.teks.small),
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
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(color: context.warna.goldSoft, borderRadius: BorderRadius.all(AppRadius.lg)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ['Serah terima', if (serahTerima.dari.isNotEmpty) serahTerima.dari].join(' Â· '),
            style: context.teks.caption.copyWith(color: context.warna.goldStrong, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.s1),
          Text(serahTerima.isi, style: context.teks.body),
        ],
      ),
    );
  }
}
