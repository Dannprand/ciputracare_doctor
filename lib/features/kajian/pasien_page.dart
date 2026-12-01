import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/header_pasien.dart';
import '../../data/providers.dart';
import '../../data/repositories/repository_exception.dart';
import '../lab/hasil_lab_tab.dart';
import 'catatan/catatan_tab.dart';
import 'disposisi/disposisi_tab.dart';
import 'igd/kajian_tab.dart';

/// Halaman pasien: header pasien + tab Kajian awal Â· Catatan Â· Hasil lab Â· Disposisi.
/// Isi tab dibuat di langkah 8â€“11.
class PasienPage extends ConsumerWidget {
  const PasienPage({super.key, required this.noReg, this.initialTab = PasienTab.kajian});

  final String noReg;
  final PasienTab initialTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final header = ref.watch(headerPasienProvider(noReg));
    final h = header.valueOrNull;

    final Widget body;
    if (header.error is DataTidakDitemukan) {
      body = const EmptyState(
        icon: Icons.person_search_outlined,
        title: 'Data pasien belum tersedia',
        message: 'Rekam pasien ini tidak ada di data contoh.',
      );
    } else if (header.hasError && h == null) {
      body = EmptyState(
        icon: Icons.cloud_off_outlined,
        title: 'Gagal memuat pasien',
        message: 'Periksa koneksi lalu coba lagi.',
        onRetry: () => ref.invalidate(headerPasienProvider(noReg)),
      );
    } else if (h == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _RingkasanPasien(h)),
          SliverToBoxAdapter(child: PatientHeader(header: h)),
          SliverPersistentHeader(pinned: true, delegate: _TabPasienHeaderDelegate()),
        ],
        body: TabBarView(
          children: [
            KajianTab(noReg: noReg),
            CatatanTab(noReg: noReg),
            HasilLabTab(noReg: noReg),
            DisposisiTab(noReg: noReg),
          ],
        ),
      );
    }

    return DefaultTabController(
      length: PasienTab.values.length,
      initialIndex: initialTab.index,
      child: Scaffold(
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
          title: Text('Detail Pasien', style: context.teks.title),
        ),
        body: body,
      ),
    );
  }
}

class _TabPasienHeaderDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 48;

  @override
  double get maxExtent => 48;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => Material(
    color: context.warna.canvas,
    child: TabBar(
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      tabs: [for (final t in PasienTab.values) Tab(text: t.label)],
    ),
  );

  @override
  bool shouldRebuild(covariant _TabPasienHeaderDelegate oldDelegate) => false;
}

/// "36 th" â†’ "36 tahun"; bentuk lain apa adanya.
String umurLengkap(String umur) => umur.replaceFirst(RegExp(r'\s*th$'), ' tahun');

/// "L" â†’ "Laki-laki", "P" â†’ "Perempuan"; bentuk lain apa adanya.
String jenisKelaminLengkap(String jk) => switch (jk.trim().toUpperCase()) {
  'L' => 'Laki-laki',
  'P' => 'Perempuan',
  _ => jk,
};

/// Nama + "Bed 2 Â· 36 tahun Â· Laki-laki" + badge No. RM (huruf mono).
class _RingkasanPasien extends StatelessWidget {
  const _RingkasanPasien(this.h);

  final HeaderPasien h;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return Container(
      margin: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s3, AppSpacing.s4, AppSpacing.s3),
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [warna.brandSoft, warna.surfaceRaised],
        ),
        border: Border.all(color: warna.brandPastel),
        borderRadius: const BorderRadius.all(AppRadius.lg),
        boxShadow: AppShadow.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Nama pasien', style: context.teks.small),
          const SizedBox(height: AppSpacing.s05),
          Text(h.nama, style: context.teks.title, maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: AppSpacing.s3),
          Wrap(
            spacing: AppSpacing.s2,
            runSpacing: AppSpacing.s2,
            children: [
              _ChipIdentitas(ikon: Icons.bed_outlined, teks: h.bed),
              _ChipIdentitas(ikon: Icons.cake_outlined, teks: umurLengkap(h.umur)),
              _ChipIdentitas(ikon: Icons.person_outline_rounded, teks: jenisKelaminLengkap(h.jk)),
              _BadgeRm(h.noRm),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChipIdentitas extends StatelessWidget {
  const _ChipIdentitas({required this.ikon, required this.teks});

  final IconData ikon;
  final String teks;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s1),
    decoration: BoxDecoration(
      color: context.warna.surfaceRaised,
      border: Border.all(color: context.warna.line),
      borderRadius: const BorderRadius.all(AppRadius.pill),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, size: AppSize.iconSm, color: context.warna.inkMuted),
        const SizedBox(width: AppSpacing.s1),
        Text(teks, style: context.teks.small),
      ],
    ),
  );
}

/// "RM 00-03-17-42" di kotak abu; nomor dengan huruf mono sekecil teks `small`.
class _BadgeRm extends StatelessWidget {
  const _BadgeRm(this.noRm);

  final String noRm;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Nomor rekam medis $noRm',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s1 + AppSpacing.s05, vertical: AppSpacing.s05),
        decoration: BoxDecoration(color: context.warna.surfaceSunken, borderRadius: BorderRadius.all(AppRadius.sm)),
        child: Text.rich(
          TextSpan(
            style: context.teks.small,
            children: [
              const TextSpan(text: 'RM '),
              TextSpan(
                text: noRm,
                style: context.teks.small.copyWith(
                  fontFamily: context.teks.data.fontFamily,
                  color: context.warna.ink,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
