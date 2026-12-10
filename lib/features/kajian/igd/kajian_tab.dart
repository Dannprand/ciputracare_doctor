import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../../../data/models/kajian_awal.dart';
import '../../../data/providers.dart';
import 'bagian_kajian.dart';

/// Tab "Kajian awal" di halaman pasien: triage, kelengkapan, daftar 6 bagian.
class KajianTab extends ConsumerWidget {
  const KajianTab({super.key, required this.noReg});

  final String noReg;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kajian = ref.watch(kajianAwalProvider(noReg));
    return AsyncBody(
      value: kajian,
      judulGalat: 'Gagal memuat kajian awal',
      onRetry: () => ref.invalidate(kajianAwalProvider(noReg)),
      builder: (k, diperbarui) => RefreshIndicator(
        onRefresh: () => ref.refresh(kajianAwalProvider(noReg).future),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s3, AppSpacing.s4, AppSpacing.s6),
          children: [
            _KartuTriage(k.triage),
            const SizedBox(height: AppSpacing.s6),
            _Kelengkapan(k),
            const SizedBox(height: AppSpacing.s3),
            ListCard(
              children: [
                for (final b in BagianKajian.values)
                  _BarisBagian(bagian: b, kajian: k, onTap: () => context.push(Routes.kajian(noReg, b.nomor))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Triage ditampilkan (bukan dipilih): skala 1–5, level aktif terisi.
class _KartuTriage extends StatelessWidget {
  const _KartuTriage(this.triage);

  final TriageKajian triage;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: AppSpacing.s2,
            children: [
              Text('Triage · ${triage.skala}', style: context.teks.bodyStrong),
              Text('Perawat: ${triage.olehPerawat}', style: context.teks.small),
            ],
          ),
          const SizedBox(height: AppSpacing.s2),
          Semantics(
            label: 'Triage level ${triage.level}, ${namaTriage(triage.level)}',
            excludeSemantics: true,
            child: Wrap(
              spacing: AppSpacing.s1,
              runSpacing: AppSpacing.s1,
              children: [
                for (var level = 1; level <= 5; level++) _SelTriage(level: level, aktif: level == triage.level),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Satu level skala: nomor + nama utuh. Level pasien terisi warna.
class _SelTriage extends StatelessWidget {
  const _SelTriage({required this.level, required this.aktif});

  final int level;
  final bool aktif;

  @override
  Widget build(BuildContext context) {
    final warna = triageTone(level).foreground(context.warna);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s1),
      decoration: BoxDecoration(
        color: aktif ? warna : context.warna.surfaceRaised,
        borderRadius: const BorderRadius.all(AppRadius.sm),
        border: Border.all(color: aktif ? warna : context.warna.line),
      ),
      child: Text(
        '$level ${namaTriage(level)}',
        style: context.teks.small.copyWith(
          color: aktif ? context.warna.onBrand : context.warna.inkMuted,
          fontWeight: aktif ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}

class _Kelengkapan extends StatelessWidget {
  const _Kelengkapan(this.k);

  final KajianAwal k;

  @override
  Widget build(BuildContext context) {
    final total = BagianKajian.values.length;
    final lengkap = BagianKajian.values.where((b) => b.lengkap(k)).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle('Kelengkapan kajian', trailing: '$lengkap dari $total bagian'),
        const SizedBox(height: AppSpacing.s3),
        // Satu ruas per bagian: terlihat bagian mana yang sudah lengkap.
        Row(
          children: [
            for (final (i, b) in BagianKajian.values.indexed) ...[
              if (i > 0) const SizedBox(width: AppSpacing.s1),
              Expanded(
                child: Container(
                  height: AppSize.progress,
                  decoration: BoxDecoration(
                    color: b.lengkap(k) ? context.warna.success : context.warna.surfaceSunken,
                    borderRadius: const BorderRadius.all(AppRadius.pill),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _BarisBagian extends StatelessWidget {
  const _BarisBagian({required this.bagian, required this.kajian, required this.onTap});

  final BagianKajian bagian;
  final KajianAwal kajian;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lengkap = bagian.lengkap(kajian);
    return ListCardItem(
      leading: Container(
        width: AppSize.icon,
        height: AppSize.icon,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: lengkap ? context.warna.successSoft : context.warna.brand,
        ),
        child: lengkap
            ? Icon(Icons.check, size: AppSize.iconSm, color: context.warna.success)
            : Text(
                '${bagian.nomor}',
                style: context.teks.small.copyWith(color: context.warna.onBrand, fontWeight: FontWeight.w700),
              ),
      ),
      title: bagian.judulDaftar,
      onTap: onTap,
    );
  }
}
