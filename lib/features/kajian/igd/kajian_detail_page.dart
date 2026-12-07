import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../../../data/models/kajian_awal.dart';
import '../../../data/providers.dart';
import 'bagian_kajian.dart';
import 'bagian_views.dart';

/// Satu bagian kajian awal, bisa digeser ke bagian lain. Navigasi bawah: Sebelumnya / Berikutnya.
class KajianDetailPage extends ConsumerStatefulWidget {
  const KajianDetailPage({super.key, required this.noReg, required this.bagianAwal});

  final String noReg;
  final BagianKajian bagianAwal;

  @override
  ConsumerState<KajianDetailPage> createState() => _KajianDetailPageState();
}

class _KajianDetailPageState extends ConsumerState<KajianDetailPage> {
  late final _halaman = PageController(initialPage: widget.bagianAwal.index);
  late BagianKajian _bagian = widget.bagianAwal;

  @override
  void dispose() {
    _halaman.dispose();
    super.dispose();
  }

  void _ke(int index) => _halaman.animateToPage(
    index,
    duration: AppMotion.kurangiGerak(context) ? Duration.zero : AppMotion.cepat,
    curve: AppMotion.masuk,
  );

  @override
  Widget build(BuildContext context) {
    final kajian = ref.watch(kajianAwalProvider(widget.noReg));
    final nama = ref.watch(headerPasienProvider(widget.noReg)).valueOrNull?.nama;
    final total = BagianKajian.values.length;

    return Scaffold(
      backgroundColor: context.warna.canvas,
      appBar: DetailAppBar(
        title: _bagian.judul,
        subtitle: Text(
          ['Kajian awal ${_bagian.nomor}/$total', ?nama].join(' · '),
          style: context.teks.caption,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(AppSpacing.s3),
          child: _Progres(aktif: _bagian.index, total: total),
        ),
      ),
      body: AsyncBody(
        value: kajian,
        judulGalat: 'Gagal memuat kajian awal',
        onRetry: () => ref.invalidate(kajianAwalProvider(widget.noReg)),
        builder: (k, diperbarui) => _isi(k),
      ),
      bottomNavigationBar: BottomBar(
        secondaryLabel: 'Sebelumnya',
        onSecondary: _bagian.index > 0 ? () => _ke(_bagian.index - 1) : null,
        primaryLabel: _bagian == BagianKajian.values.last ? 'Selesai' : 'Berikutnya',
        onPrimary: _bagian.index < total - 1 ? () => _ke(_bagian.index + 1) : () => Navigator.of(context).pop(),
      ),
    );
  }

  // Tarik ke bawah dari daftar di dalam halaman (kedalaman 1: di dalam PageView).
  Widget _isi(KajianAwal k) => RefreshIndicator(
    notificationPredicate: (n) => n.depth == 1,
    onRefresh: () => ref.refresh(kajianAwalProvider(widget.noReg).future),
    child: PageView(
      controller: _halaman,
      onPageChanged: (i) => setState(() => _bagian = BagianKajian.values[i]),
      children: [for (final b in BagianKajian.values) BagianView(bagian: b, kajian: k)],
    ),
  );
}

/// Garis progres 6 langkah.
class _Progres extends StatelessWidget {
  const _Progres({required this.aktif, required this.total});

  final int aktif;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Bagian ${aktif + 1} dari $total',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s2),
        child: Row(
          children: [
            for (var i = 0; i < total; i++) ...[
              if (i > 0) const SizedBox(width: AppSpacing.s1),
              Expanded(
                child: AnimatedContainer(
                  duration: AppMotion.kurangiGerak(context) ? Duration.zero : AppMotion.cepat,
                  height: AppSize.progress,
                  decoration: BoxDecoration(
                    color: i <= aktif ? context.warna.brand : context.warna.line,
                    borderRadius: const BorderRadius.all(AppRadius.pill),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
