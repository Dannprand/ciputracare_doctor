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
                SliverToBoxAdapter(
                  child: PatientHeader(header: h, identitas: _Identitas(h)),
                ),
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

/// Nama lengkap (tidak dipotong) + bed, umur, jenis kelamin, No. RM.
class _Identitas extends StatelessWidget {
  const _Identitas(this.h);

  final HeaderPasien h;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna.onBrand;
    final teks = context.teks.body.copyWith(color: warna);
    final kuat = context.teks.bodyStrong.copyWith(color: warna);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(h.nama, style: context.teks.display.copyWith(color: warna)),
        const SizedBox(height: AppSpacing.s1),
        Wrap(
          spacing: AppSpacing.s3,
          runSpacing: AppSpacing.s1,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(h.bed, style: kuat),
            Text(umurLengkap(h.umur), style: teks),
            Text(jenisKelaminLengkap(h.jk), style: teks),
            Semantics(
              label: 'Nomor rekam medis ${h.noRm}',
              excludeSemantics: true,
              child: Text.rich(
                TextSpan(
                  style: teks,
                  children: [
                    const TextSpan(text: 'RM '),
                    TextSpan(
                      text: h.noRm,
                      style: context.teks.data.copyWith(color: warna),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
