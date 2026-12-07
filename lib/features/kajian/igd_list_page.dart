import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../app/tab_page_header.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/pasien_igd.dart';
import '../../data/providers.dart';
import '../auth/auth_controller.dart';
import '../home/beranda_page.dart' show infoShift;
import 'pasien_card.dart';
import 'saring_pasien.dart';

/// Daftar pasien IGD: Pasien saya / Semua IGD, cari, urut triage lalu jam datang.
class IgdListPage extends ConsumerStatefulWidget {
  const IgdListPage({super.key});

  @override
  ConsumerState<IgdListPage> createState() => _IgdListPageState();
}

class _IgdListPageState extends ConsumerState<IgdListPage> {
  final _cari = TextEditingController();
  bool _hanyaSaya = true;

  @override
  void dispose() {
    _cari.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pasien = ref.watch(daftarPasienIgdProvider);
    final dokter = ref.watch(authControllerProvider).dokter;

    return Scaffold(
      backgroundColor: context.warna.canvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TabPageHeader(title: 'Pasien IGD', info: infoShift(DateTime.now(), dokter)),
          Expanded(
            child: AsyncBody(
              value: pasien,
              judulGalat: 'Gagal memuat pasien',
              onRetry: () => ref.invalidate(daftarPasienIgdProvider),
              builder: (semua, _) =>
                  RefreshIndicator(onRefresh: () => ref.refresh(daftarPasienIgdProvider.future), child: _daftar(semua)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _daftar(List<PasienIgd> semua) {
    final kueri = _cari.text.trim();
    final tampil = saringPasien(semua, hanyaSaya: _hanyaSaya, kueri: kueri);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s6),
      children: [
        Row(
          children: [
            Expanded(
              child: _KolomCari(controller: _cari, onChanged: () => setState(() {})),
            ),
            const SizedBox(width: AppSpacing.s2),
            _FilterPasienButton(hanyaSaya: _hanyaSaya, onSelected: (nilai) => setState(() => _hanyaSaya = nilai)),
          ],
        ),
        const SizedBox(height: AppSpacing.s4),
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
              child: PasienCard(pasien: p, onTap: () => context.push(Routes.pasien(p.noReg))),
            ),
      ],
    );
  }
}

class _FilterPasienButton extends StatelessWidget {
  const _FilterPasienButton({required this.hanyaSaya, required this.onSelected});

  final bool hanyaSaya;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return Container(
      decoration: BoxDecoration(
        color: hanyaSaya ? warna.brandSoft : warna.surfaceRaised,
        border: Border.all(color: hanyaSaya ? warna.brandPastel : warna.line),
        borderRadius: const BorderRadius.all(AppRadius.pill),
      ),
      child: SizedBox.square(
        dimension: AppSpacing.minTouch + AppSpacing.s2,
        child: PopupMenuButton<bool>(
          tooltip: hanyaSaya ? 'Filter aktif: Pasien saya' : 'Filter pasien',
          initialValue: hanyaSaya,
          onSelected: onSelected,
          color: warna.surfaceRaised,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: const BorderRadius.all(AppRadius.md),
            side: BorderSide(color: warna.line),
          ),
          padding: EdgeInsets.zero,
          icon: Badge(
            isLabelVisible: hanyaSaya,
            smallSize: AppSize.dot,
            backgroundColor: warna.brand,
            child: Icon(Icons.filter_list_rounded, color: hanyaSaya ? warna.brandStrong : warna.inkMuted),
          ),
          itemBuilder: (context) => [
            PopupMenuItem(
              value: true,
              child: _PilihanFilter(ikon: Icons.person_outline_rounded, label: 'Pasien saya', selected: hanyaSaya),
            ),
            PopupMenuItem(
              value: false,
              child: _PilihanFilter(ikon: Icons.groups_2_outlined, label: 'Semua IGD', selected: !hanyaSaya),
            ),
          ],
        ),
      ),
    );
  }
}

class _PilihanFilter extends StatelessWidget {
  const _PilihanFilter({required this.ikon, required this.label, required this.selected});

  final IconData ikon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(ikon, size: AppSize.iconSm, color: context.warna.inkMuted),
      const SizedBox(width: AppSpacing.s2),
      Expanded(child: Text(label, style: context.teks.body)),
      if (selected) Icon(Icons.check_rounded, size: AppSize.iconSm, color: context.warna.brand),
    ],
  );
}

class _KolomCari extends StatelessWidget {
  const _KolomCari({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: const BorderRadius.all(AppRadius.pill),
      borderSide: BorderSide(color: context.warna.line),
    );
    return TextField(
      controller: controller,
      onChanged: (_) => onChanged(),
      textInputAction: TextInputAction.search,
      style: context.teks.body,
      decoration: InputDecoration(
        filled: true,
        fillColor: context.warna.surfaceRaised,
        hintText: 'Cari nama, No. RM, atau No. registrasi',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: 'Hapus pencarian',
                icon: const Icon(Icons.close),
                onPressed: () {
                  controller.clear();
                  onChanged();
                },
              ),
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s3),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: context.warna.brand, width: AppSize.stroke),
        ),
      ),
    );
  }
}
