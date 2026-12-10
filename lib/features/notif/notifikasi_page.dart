import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/notifikasi.dart';
import '../../data/providers.dart';
import 'notif_providers.dart';

/// Notifikasi. "Tandai dibaca" hanya disimpan di perangkat ini.
class NotifikasiPage extends ConsumerStatefulWidget {
  const NotifikasiPage({super.key});

  @override
  ConsumerState<NotifikasiPage> createState() => _NotifikasiPageState();
}

class _NotifikasiPageState extends ConsumerState<NotifikasiPage> {
  /// `null` = semua.
  NotifikasiJenis? _filter;

  @override
  Widget build(BuildContext context) {
    final notif = ref.watch(notifikasiProvider);
    final dibaca = ref.watch(notifDibacaProvider);
    final belum = ref.watch(jumlahBelumDibacaProvider);
    final semua = notif.valueOrNull ?? const <Notifikasi>[];

    bool belumDibaca(Notifikasi n) => n.belumDibaca && !dibaca.contains(n.id);

    return Scaffold(
      backgroundColor: context.warna.canvas,
      appBar: const DetailAppBar(title: 'Notifikasi'),
      body: AsyncBody(
        value: notif,
        judulGalat: 'Gagal memuat notifikasi',
        onRetry: () => ref.invalidate(notifikasiProvider),
        builder: (list, diperbarui) {
          final tampil = _filter == null ? list : list.where((n) => n.jenis == _filter).toList();
          return RefreshIndicator(
            onRefresh: () => ref.refresh(notifikasiProvider.future),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s4, AppSpacing.s6),
              children: [
                _RingkasanBelumDibaca(
                  jumlah: belum,
                  onTandaiSemua: () => ref.read(notifDibacaProvider.notifier).tandai(semua.map((n) => n.id)),
                ),
                const SizedBox(height: AppSpacing.s3),
                Wrap(
                  spacing: AppSpacing.s2,
                  children: [
                    for (final (label, jenis) in [
                      ('Semua', null),
                      ('IGD', NotifikasiJenis.igd),
                      ('Lab', NotifikasiJenis.lab),
                    ])
                      FilterPill(
                        label: label,
                        selected: _filter == jenis,
                        onTap: () => setState(() => _filter = jenis),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s6),
                const SectionTitle('Terbaru'),
                const SizedBox(height: AppSpacing.s3),
                if (tampil.isEmpty)
                  const EmptyState(icon: Icons.notifications_none, title: 'Tidak ada notifikasi')
                else
                  for (final n in tampil)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.s3),
                      child: _BarisNotif(notif: n, belumDibaca: belumDibaca(n), onTap: () => _buka(n)),
                    ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _buka(Notifikasi n) {
    ref.read(notifDibacaProvider.notifier).tandai([n.id]);
    if (n.noReg != null) context.push(Routes.pasien(n.noReg!, tab: PasienTab.fromKey(n.tab)));
  }
}

class _RingkasanBelumDibaca extends StatelessWidget {
  const _RingkasanBelumDibaca({required this.jumlah, required this.onTandaiSemua});

  final int jumlah;
  final VoidCallback onTandaiSemua;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return HeroSurface(
      child: Row(
        children: [
          // Console: angka sebagai bacaan berhuruf data, kalimatnya di huruf biasa.
          Expanded(
            child: jumlah == 0
                ? Text('Semua sudah dibaca', style: context.teks.title)
                : Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: '$jumlah', style: context.teks.hero),
                        TextSpan(text: ' notifikasi belum dibaca', style: context.teks.caption),
                      ],
                    ),
                  ),
          ),
          if (jumlah > 0)
            IconButton(
              tooltip: 'Tandai semua dibaca',
              onPressed: onTandaiSemua,
              icon: const Icon(Icons.done_all_rounded),
              color: warna.brand,
              constraints: const BoxConstraints.tightFor(width: AppSpacing.minTouch, height: AppSpacing.minTouch),
              padding: EdgeInsets.zero,
            )
          else
            Icon(Icons.check_circle_outline_rounded, color: warna.success, size: AppSize.icon),
        ],
      ),
    );
  }
}

class _BarisNotif extends StatelessWidget {
  const _BarisNotif({required this.notif, required this.belumDibaca, required this.onTap});

  final Notifikasi notif;
  final bool belumDibaca;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final n = notif;
    final warna = context.warna;
    final (ikon, tone) = switch (n.tone) {
      NotifikasiTone.danger => (Icons.warning_amber_rounded, ChipTone.danger),
      NotifikasiTone.warn => (Icons.warning_amber_rounded, ChipTone.warn),
      NotifikasiTone.info => (
        n.jenis == NotifikasiJenis.lab ? Icons.science_outlined : Icons.medical_services_outlined,
        ChipTone.info,
      ),
      NotifikasiTone.neutral => (Icons.schedule, ChipTone.neutral),
    };

    return SurfaceCard(
      // Console: belum dibaca = judul tebal + chip "Baru" bertint merek; merah hanya untuk kritis.
      tone: CardTone.plain,
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.s3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(
            icon: ikon,
            color: tone.foreground(warna),
            background: tone == ChipTone.info ? warna.surfaceRaised : tone.background(warna),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: Text(n.judul, style: belumDibaca ? context.teks.bodyStrong : context.teks.body)),
                    const SizedBox(width: AppSpacing.s2),
                    Text(n.jam, style: context.teks.small),
                  ],
                ),
                Text(n.isi, style: context.teks.caption),
                // Di bawah isi agar judul mendapat lebar penuh.
                if (belumDibaca) ...[
                  const SizedBox(height: AppSpacing.s2),
                  Semantics(
                    label: 'Belum dibaca',
                    child: const ExcludeSemantics(child: StatusChip('Baru', tone: ChipTone.info)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
