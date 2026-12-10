import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../app/tab_page_header.dart';
import '../../core/motion/app_motion.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/chat_bubble.dart';
import '../../core/widgets/hero_card.dart';
import '../../core/widgets/icon_tile.dart';
import '../../core/widgets/section_title.dart';
import '../../core/widgets/surface_card.dart';
import 'chat_controller.dart';
import 'widgets/cipcare_avatar.dart';

/// Tab CipCare. Awal: model 3D besar di tengah + tombol mulai. Setelah memilih: model mengecil di atas, ruang obrolan di bawahnya.
class CipCarePage extends ConsumerWidget {
  const CipCarePage({super.key});

  static const _tinggiAvatarKecil = 96.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mulai = ref.watch(chatProvider.select((s) => s.mulai));
    final durasi = AppMotion.kurangiGerak(context) ? Duration.zero : AppMotion.halaman;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.warna.canvas,
      body: Column(
        children: [
          const TabPageHeader(title: 'CipCare'),
          Expanded(
            child: LayoutBuilder(
              builder: (context, box) => Column(
                children: [
                  AnimatedContainer(
                    duration: durasi,
                    curve: AppMotion.masuk,
                    height: mulai ? _tinggiAvatarKecil : box.maxHeight * 0.4,
                    width: double.infinity,
                    child: ref.watch(cipcareModelProvider)(!mulai),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: AppMotion.cepat,
                      child: mulai
                          ? const _RuangObrolan(key: ValueKey('obrolan'))
                          : const _PanelMulai(key: ValueKey('mulai')),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PanelMulai extends ConsumerWidget {
  const _PanelMulai({super.key});

  /// Urutan sama dengan [pilihanMulai].
  static const _ikon = [
    Icons.people_alt_outlined,
    Icons.science_outlined,
    Icons.menu_book_outlined,
    Icons.chat_bubble_outline_rounded,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.warna;
    final t = context.teks;
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s4, AppSpacing.s6),
      children: [
        HeroSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Halo, Dok. Saya CipCare.', style: t.display.copyWith(color: c.onBrand)),
              const SizedBox(height: AppSpacing.s1),
              Text(
                'Jawaban hanya untuk dibaca, tidak mengubah data Medinfras.',
                style: t.caption.copyWith(color: c.onBrand),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s6),
        const SectionTitle('Mulai dari sini'),
        const SizedBox(height: AppSpacing.s3),
        for (final (i, p) in pilihanMulai.indexed) ...[
          SurfaceCard(
            onTap: () => ref.read(chatProvider.notifier).kirim(p.teks),
            padding: const EdgeInsets.all(AppSpacing.s3),
            child: Row(
              children: [
                IconTile(icon: _ikon[i % _ikon.length], color: c.brand, background: c.brandSoft),
                const SizedBox(width: AppSpacing.s3),
                Expanded(child: Text(p.label, style: t.bodyStrong)),
                const SizedBox(width: AppSpacing.s2),
                Icon(Icons.chevron_right_rounded, color: c.inkMuted, size: AppSize.iconSm),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s3),
        ],
      ],
    );
  }
}

class _RuangObrolan extends ConsumerStatefulWidget {
  const _RuangObrolan({super.key});

  @override
  ConsumerState<_RuangObrolan> createState() => _RuangObrolanState();
}

class _RuangObrolanState extends ConsumerState<_RuangObrolan> {
  final _isi = TextEditingController();
  final _gulir = ScrollController();

  @override
  void dispose() {
    _isi.dispose();
    _gulir.dispose();
    super.dispose();
  }

  void _kirim() {
    final teks = _isi.text;
    _isi.clear();
    ref.read(chatProvider.notifier).kirim(teks);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    final t = context.teks;
    final s = ref.watch(chatProvider);
    ref.listen(chatProvider.select((x) => x.pesan.length), (_, _) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_gulir.hasClients) {
          _gulir.animateTo(_gulir.position.maxScrollExtent, duration: AppMotion.cepat, curve: AppMotion.masuk);
        }
      });
    });
    final jam = DateFormat('HH:mm');
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            controller: _gulir,
            padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s4, AppSpacing.s3),
            itemCount: s.pesan.length + (s.mengetik ? 1 : 0),
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s2),
            itemBuilder: (context, i) {
              if (i == s.pesan.length) {
                return const ChatBubble(teks: 'CipCare sedang menjawab…', dariPengguna: false);
              }
              final p = s.pesan[i];
              return ChatBubble(teks: p.teks, dariPengguna: p.dariDokter, keterangan: jam.format(p.waktu));
            },
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: c.surfaceRaised,
            border: Border(
              top: BorderSide(color: c.line, width: AppSize.strokeThin),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s2, AppSpacing.s2),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _isi,
                      style: t.body,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _kirim(),
                      decoration: InputDecoration(
                        hintText: 'Tulis pertanyaan',
                        hintStyle: t.body.copyWith(color: c.inkMuted),
                        isDense: true,
                        filled: true,
                        fillColor: c.surfaceSunken,
                        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s3),
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(AppRadius.pill),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s2),
                  IconButton.filled(
                    onPressed: s.mengetik ? null : _kirim,
                    tooltip: 'Kirim pertanyaan',
                    constraints: const BoxConstraints(minWidth: AppSpacing.minTouch, minHeight: AppSpacing.minTouch),
                    style: IconButton.styleFrom(
                      backgroundColor: c.brand,
                      foregroundColor: c.onBrand,
                      disabledBackgroundColor: c.surfaceSunken,
                      disabledForegroundColor: c.lineStrong,
                    ),
                    icon: const Icon(Icons.arrow_upward_rounded),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
