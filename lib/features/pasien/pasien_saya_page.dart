import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/pasien.dart';
import '../../data/models/pasien_igd.dart';
import '../../data/providers.dart';
import '../kajian/kolom_cari.dart';
import '../kajian/saring_pasien.dart';

/// Semua kunjungan dokter yang sedang berjalan (dokter kunjungan atau DPJP): IGD kemarin–hari ini,
/// rawat inap yang belum pulang, rawat jalan hari ini. Dibuka dari kartu "Pasien saya" di Beranda.
class PasienSayaPage extends ConsumerStatefulWidget {
  const PasienSayaPage({super.key});

  @override
  ConsumerState<PasienSayaPage> createState() => _PasienSayaPageState();
}

class _PasienSayaPageState extends ConsumerState<PasienSayaPage> {
  final _cari = TextEditingController();

  /// `null` = semua asal.
  AsalPasien? _asal;

  @override
  void dispose() {
    _cari.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.warna.canvas,
      appBar: const DetailAppBar(title: 'Pasien saya'),
      body: AsyncBody(
        value: ref.watch(pasienSayaProvider),
        judulGalat: 'Gagal memuat pasien',
        onRetry: () => ref.invalidate(pasienSayaProvider),
        builder: (semua, _) =>
            RefreshIndicator(onRefresh: () => ref.refresh(pasienSayaProvider.future), child: _daftar(semua)),
      ),
    );
  }

  Widget _daftar(List<Pasien> semua) {
    final kueri = _cari.text.trim();
    final asalAda = [
      for (final a in AsalPasien.values)
        if (semua.any((p) => p.asalPasien == a)) a,
    ];
    final tampil = semua
        .where((p) => (_asal == null || p.asalPasien == _asal) && cocokKueri(kueri, [p.nama, p.noRm, p.noReg]))
        .toList();

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s6),
      children: [
        HeroCard(
          ikon: Icons.people_alt_outlined,
          label: 'Pasien saya',
          angka: '${semua.length}',
          keterangan: 'kunjungan berjalan di semua unit',
        ),
        const SizedBox(height: AppSpacing.s3),
        KolomCari(controller: _cari, onChanged: () => setState(() {})),
        if (asalAda.length > 1) ...[
          const SizedBox(height: AppSpacing.s3),
          Wrap(
            spacing: AppSpacing.s2,
            runSpacing: AppSpacing.s2,
            children: [
              FilterPill(
                label: 'Semua',
                count: semua.length,
                selected: _asal == null,
                onTap: () => setState(() => _asal = null),
              ),
              for (final a in asalAda)
                FilterPill(
                  label: a.label,
                  count: semua.where((p) => p.asalPasien == a).length,
                  selected: _asal == a,
                  onTap: () => setState(() => _asal = a),
                ),
            ],
          ),
        ],
        const SizedBox(height: AppSpacing.s6),
        const SectionTitle('Daftar pasien'),
        const SizedBox(height: AppSpacing.s3),
        if (tampil.isEmpty)
          EmptyState(
            icon: kueri.isEmpty ? Icons.bed_outlined : Icons.search_off,
            title: kueri.isEmpty ? 'Belum ada pasien' : 'Pasien tidak ditemukan',
            message: kueri.isEmpty ? null : 'Coba nama lain, No. RM, atau No. registrasi.',
          )
        else
          for (final p in tampil)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s3),
              child: _KartuPasien(pasien: p, onTap: () => context.push(Routes.pasien(p.noReg))),
            ),
      ],
    );
  }
}

/// Kartu satu kunjungan: nama + tempat, umur · jk · unit, keluhan, status.
class _KartuPasien extends StatelessWidget {
  const _KartuPasien({required this.pasien, required this.onTap});

  final Pasien pasien;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = pasien;
    final tempat = [?p.bed, ?p.ruang, ?p.kelas].join(' · ');
    final unit = p.unitPelayanan ?? p.asalPasien?.label;
    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.s3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (p.triage case final t?) ...[TriageTile(level: t), const SizedBox(width: AppSpacing.s3)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: Text(p.nama, style: context.teks.title)),
                    if (tempat.isNotEmpty) ...[
                      const SizedBox(width: AppSpacing.s2),
                      Flexible(
                        child: Text(tempat, style: context.teks.caption, textAlign: TextAlign.end),
                      ),
                    ],
                  ],
                ),
                Text([p.umur, p.jk, ?unit, 'datang ${p.datang}'].join(' · '), style: context.teks.small),
                if (p.keluhan case final k?) ...[
                  const SizedBox(height: AppSpacing.s1),
                  Text(k, style: context.teks.body),
                ],
                if (p.status case final s?) ...[
                  const SizedBox(height: AppSpacing.s2),
                  StatusChip(s, tone: _nada(p.statusTone)),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s2),
          Icon(Icons.chevron_right_rounded, color: context.warna.inkMuted, size: AppSize.icon),
        ],
      ),
    );
  }

  static ChipTone _nada(StatusTone? tone) => switch (tone) {
    StatusTone.warn || StatusTone.todo => ChipTone.warn,
    StatusTone.done => ChipTone.success,
    StatusTone.lab || null => ChipTone.neutral,
  };
}
