import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

/// Halaman pasien: header pasien + tab Kajian awal · Catatan · Hasil lab · Disposisi.
/// Isi tab dibuat di langkah 8–11.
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
      // Navigasi tab di atas dan tetap terlihat; identitas + vital menggulung di bawahnya.
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s4, AppSpacing.s2),
            child: PillTabBar(labels: [for (final t in PasienTab.values) t.label]),
          ),
          Expanded(
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(child: _RingkasanPasien(h)),
                SliverToBoxAdapter(child: PatientHeader(header: h)),
              ],
              body: TabBarView(
                children: [
                  KajianTab(noReg: noReg),
                  CatatanTab(noReg: noReg),
                  HasilLabTab(noReg: noReg),
                  DisposisiTab(noReg: noReg),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return DefaultTabController(
      length: PasienTab.values.length,
      initialIndex: initialTab.index,
      child: Scaffold(
        backgroundColor: context.warna.canvas,
        appBar: const DetailAppBar(title: 'Detail Pasien'),
        body: body,
      ),
    );
  }
}

/// "36 th" → "36 tahun"; bentuk lain apa adanya.
String umurLengkap(String umur) => umur.replaceFirst(RegExp(r'\s*th$'), ' tahun');

/// "L" → "Laki-laki", "P" → "Perempuan"; bentuk lain apa adanya.
String jenisKelaminLengkap(String jk) => switch (jk.trim().toUpperCase()) {
  'L' => 'Laki-laki',
  'P' => 'Perempuan',
  _ => jk,
};

/// Nama + "Bed 2 · 36 tahun · Laki-laki" + badge No. RM (huruf mono).
class _RingkasanPasien extends StatelessWidget {
  const _RingkasanPasien(this.h);

  final HeaderPasien h;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s4, AppSpacing.s3),
      child: SurfaceCard(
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
                InfoPill(icon: Icons.bed_outlined, teks: h.bed, netral: true),
                InfoPill(icon: Icons.cake_outlined, teks: umurLengkap(h.umur), netral: true),
                InfoPill(icon: Icons.person_outline_rounded, teks: jenisKelaminLengkap(h.jk), netral: true),
                _BadgeRm(h.noRm),
              ],
            ),
          ],
        ),
      ),
    );
  }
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
