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
<<<<<<< HEAD
      backgroundColor: context.warna.canvas,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: context.warna.canvas,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 72,
        centerTitle: true,
        leadingWidth: context.canPop() ? 56 : 0,
        leading: context.canPop()
            ? IconButton(
                tooltip: 'Kembali',
                onPressed: () => context.pop(),
                icon: const Icon(Icons.chevron_left_rounded, size: 28),
              )
            : null,
        title: Text('Notifikasi', style: context.teks.title),
      ),
=======
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text('Notifikasi', style: context.teks.title)),
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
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
<<<<<<< HEAD
              padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s5, AppSpacing.s4, AppSpacing.s6),
=======
              padding: AppSpacing.pageBody,
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
              children: [
                SurfaceCard(
                  bayangan: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.notifications_active_outlined, color: context.warna.brand),
                          const SizedBox(width: AppSpacing.s3),
                          Expanded(
                            child: Text(
                              belum == 0 ? 'Semua sudah dibaca' : '$belum belum dibaca',
                              style: context.teks.section,
                            ),
                          ),
                        ],
                      ),
                      if (belum > 0)
                        TextButton.icon(
                          icon: const Icon(Icons.done_all_rounded),
                          label: const Text('Tandai semua dibaca'),
                          onPressed: () => ref.read(notifDibacaProvider.notifier).tandai(semua.map((n) => n.id)),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.s4),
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
                const SizedBox(height: AppSpacing.s3),
                _RingkasanBelumDibaca(
                  jumlah: belum,
                  onTandaiSemua: () => ref.read(notifDibacaProvider.notifier).tandai(semua.map((n) => n.id)),
                ),
                const SizedBox(height: AppSpacing.s4),
                if (tampil.isEmpty)
                  const EmptyState(icon: Icons.notifications_none, title: 'Tidak ada notifikasi')
                else
                  for (final n in tampil)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.s2),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3, vertical: AppSpacing.s2),
      decoration: BoxDecoration(
        color: warna.brandSoft,
        border: Border.all(color: warna.brandPastel),
        borderRadius: const BorderRadius.all(AppRadius.lg),
      ),
      child: Row(
        children: [
          Container(
            width: AppSpacing.s8,
            height: AppSpacing.s8,
            decoration: BoxDecoration(color: warna.surfaceRaised, borderRadius: const BorderRadius.all(AppRadius.md)),
            child: Icon(Icons.notifications_active_outlined, color: warna.brand, size: AppSize.iconSm),
          ),
          const SizedBox(width: AppSpacing.s2),
          Expanded(
            child: Text(
              jumlah == 0 ? 'Semua sudah dibaca' : '$jumlah notifikasi belum dibaca',
              style: context.teks.bodyStrong,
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
    final (ikon, tone) = switch (n.tone) {
      NotifikasiTone.danger => (Icons.warning_amber_rounded, ChipTone.danger),
      NotifikasiTone.warn => (Icons.warning_amber_rounded, ChipTone.warn),
      NotifikasiTone.info => (
        n.jenis == NotifikasiJenis.lab ? Icons.science_outlined : Icons.medical_services_outlined,
        ChipTone.info,
      ),
      NotifikasiTone.neutral => (Icons.schedule, ChipTone.neutral),
    };

    return Material(
<<<<<<< HEAD
      color: belumDibaca ? context.warna.brandSoft : context.warna.surfaceRaised,
      elevation: belumDibaca ? 2 : 1,
      surfaceTintColor: Colors.transparent,
=======
      color: context.warna.surfaceRaised,
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(AppRadius.lg),
        side: BorderSide(color: belumDibaca ? context.warna.brandPastel : context.warna.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: AppSpacing.s8 + AppSpacing.s1,
                height: AppSpacing.s8 + AppSpacing.s1,
                decoration: BoxDecoration(
                  color: tone.background(context.warna),
                  borderRadius: const BorderRadius.all(AppRadius.md),
                ),
                child: Icon(ikon, color: tone.foreground(context.warna), size: AppSize.icon - AppSpacing.s1),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(n.judul, style: belumDibaca ? context.teks.bodyStrong : context.teks.body),
                        ),
                        const SizedBox(width: AppSpacing.s2),
                        Text(n.jam, style: context.teks.small),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s1),
                    Text(n.isi, style: context.teks.caption),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s2),
              if (belumDibaca)
                Semantics(
                  label: 'Belum dibaca',
                  child: ExcludeSemantics(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s1),
                      decoration: BoxDecoration(
                        color: context.warna.dangerFill,
                        borderRadius: const BorderRadius.all(AppRadius.pill),
                      ),
                      child: Text(
                        'BARU',
                        style: context.teks.small.copyWith(
                          color: context.warna.onDanger,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
